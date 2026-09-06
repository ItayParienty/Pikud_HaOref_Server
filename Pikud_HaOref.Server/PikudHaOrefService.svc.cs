using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.IO;
using System.Net.Http;
using System.Web.Hosting;

namespace PikudHaOref.Server
{
    public class PikudHaOrefService : IPikudHaOrefService
    {
        // Overwrites the live database with the saved backup copy, for testing
        public void ResetDatabase()
        {
            string dbPath = HostingEnvironment.MapPath("~/App_Data/Pikud_HaOref_DB.accdb");
            string backupPath = HostingEnvironment.MapPath("~/App_Data/Pikud_HaOref_DB_Backup.accdb");

            // Frees any pooled connections that are still holding the file open
            OleDbConnection.ReleaseObjectPool();
            File.Copy(backupPath, dbPath, true);
        }

        // Fetches the most recent real alert from the public archive, without saving anything to the database
        public string GetLatestKnownAlert()
        {
            const string csvUrl = "https://raw.githubusercontent.com/dleshem/israel-alerts-data/main/israel-alerts.csv";
            string csvTail;

            using (HttpClient httpClient = new HttpClient())
            {
                httpClient.DefaultRequestHeaders.Range = new System.Net.Http.Headers.RangeHeaderValue(null, 4000);
                HttpResponseMessage response = httpClient.GetAsync(csvUrl).Result;
                csvTail = response.Content.ReadAsStringAsync().Result;
            }

            string[] lines = csvTail.Split('\n');

            // Walk backwards from the end of the file to find the most recent real alert (skip "event ended" rows)
            for (int i = lines.Length - 1; i >= 0; i--)
            {
                string line = lines[i].Trim();
                if (string.IsNullOrEmpty(line)) continue;

                string[] fields = ParseCsvLine(line);
                if (fields.Length < 6) continue;

                string categoryDesc = fields[5];
                if (categoryDesc.Contains("הסתיים") || categoryDesc.Contains("הוסר")) continue;

                string city = fields[0].Split(',')[0].Trim();
                return categoryDesc + " - " + city + " (" + fields[1] + " " + fields[2] + ")";
            }

            return null;
        }

        // Splits one CSV line into fields, respecting quoted values that contain commas
        private string[] ParseCsvLine(string line)
        {
            List<string> fields = new List<string>();
            bool inQuotes = false;
            string current = "";

            foreach (char c in line)
            {
                if (c == '"')
                {
                    inQuotes = !inQuotes;
                }
                else if (c == ',' && !inQuotes)
                {
                    fields.Add(current);
                    current = "";
                }
                else
                {
                    current += c;
                }
            }
            fields.Add(current);

            return fields.ToArray();
        }

        public List<Threat> GetThreats()
        {
            List<Threat> threats = new List<Threat>();
            string query = "SELECT [Threat_ID], [Type], [Date], [Time], [City], [Region], [Severity], [Status] FROM [Threat] ORDER BY [Threat_ID] DESC";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            using (OleDbDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    threats.Add(new Threat
                    {
                        ThreatId = (int)reader["Threat_ID"],
                        Type = reader["Type"].ToString(),
                        Date = (System.DateTime)reader["Date"],
                        Time = (System.DateTime)reader["Time"],
                        City = reader["City"].ToString(),
                        Region = reader["Region"].ToString(),
                        Severity = reader["Severity"].ToString(),
                        Status = reader["Status"].ToString()
                    });
                }
            }

            return threats;
        }

        public void AddThreat(Threat threat)
        {
            string query = "INSERT INTO [Threat] ([Type], [Date], [Time], [City], [Region], [Severity], [Status]) VALUES (?, ?, ?, ?, ?, ?, ?)";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            {
                command.Parameters.AddWithValue("?", threat.Type);
                command.Parameters.AddWithValue("?", threat.Date);
                command.Parameters.AddWithValue("?", threat.Time);
                command.Parameters.AddWithValue("?", threat.City);
                command.Parameters.AddWithValue("?", threat.Region);
                command.Parameters.AddWithValue("?", threat.Severity);
                command.Parameters.AddWithValue("?", threat.Status);

                command.ExecuteNonQuery();
            }
        }

        public List<EmergencyEvent> GetEvents()
        {
            List<EmergencyEvent> events = new List<EmergencyEvent>();
            string query = "SELECT [Event_ID], [Event_Name], [Start_Date], [End_Date], [Location], [In_Progress], [Description] FROM [Emergency_Event] ORDER BY [Event_ID] DESC";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            using (OleDbDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    events.Add(new EmergencyEvent
                    {
                        EventId = (int)reader["Event_ID"],
                        EventName = reader["Event_Name"].ToString(),
                        StartDate = (System.DateTime)reader["Start_Date"],
                        EndDate = (System.DateTime)reader["End_Date"],
                        Location = reader["Location"].ToString(),
                        InProgress = (bool)reader["In_Progress"],
                        Description = reader["Description"].ToString()
                    });
                }
            }

            return events;
        }

        public void AddEvent(EmergencyEvent emergencyEvent)
        {
            string query = "INSERT INTO [Emergency_Event] ([Event_Name], [Start_Date], [End_Date], [Location], [In_Progress], [Description]) VALUES (?, ?, ?, ?, ?, ?)";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            {
                command.Parameters.AddWithValue("?", emergencyEvent.EventName);
                command.Parameters.AddWithValue("?", emergencyEvent.StartDate);
                command.Parameters.AddWithValue("?", emergencyEvent.EndDate);
                command.Parameters.AddWithValue("?", emergencyEvent.Location);
                command.Parameters.AddWithValue("?", emergencyEvent.InProgress);
                command.Parameters.AddWithValue("?", emergencyEvent.Description);

                command.ExecuteNonQuery();
            }
        }

        public List<Team> GetTeams()
        {
            List<Team> teams = new List<Team>();
            string query = "SELECT * FROM [Team] ORDER BY [Team_ID] DESC";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            using (OleDbDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    teams.Add(new Team
                    {
                        TeamId = (int)reader["Team_ID"],
                        Department = reader["Department"].ToString(),
                        Availability = (bool)reader["Availability"],
                        Eta = (int)reader["ETA"],
                        Maintenance = reader["Maintenance"].ToString(),
                        Location = reader["Location"].ToString(),
                        Mission = (int)reader["Mission"],
                        ResourcesAssigned = (int)reader["Resources_Assigned"]
                    });
                }
            }

            return teams;
        }

        public void AddTeam(Team team)
        {
            string query = "INSERT INTO [Team] ([Department], [Availability], [ETA], [Maintenance], [Location], [Mission], [Resources_Assigned]) VALUES (?, ?, ?, ?, ?, ?, ?)";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            {
                command.Parameters.AddWithValue("?", team.Department);
                command.Parameters.AddWithValue("?", team.Availability);
                command.Parameters.AddWithValue("?", team.Eta);
                command.Parameters.AddWithValue("?", team.Maintenance);
                command.Parameters.AddWithValue("?", team.Location);
                command.Parameters.AddWithValue("?", team.Mission);
                command.Parameters.AddWithValue("?", team.ResourcesAssigned);

                command.ExecuteNonQuery();
            }
        }

        public List<ThreatResponse> GetResponses()
        {
            List<ThreatResponse> responses = new List<ThreatResponse>();
            string query = "SELECT [Response_ID], [Threat_Ref], [Action_Type], [Status], [Date], [Time], [Coords], [Resources], [Teams_Assigned] FROM [Response] ORDER BY [Response_ID] DESC";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            using (OleDbDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    responses.Add(new ThreatResponse
                    {
                        ResponseId = (int)reader["Response_ID"],
                        ThreatId = (int)reader["Threat_Ref"],
                        ActionType = reader["Action_Type"].ToString(),
                        Status = reader["Status"].ToString(),
                        Date = (System.DateTime)reader["Date"],
                        Time = (System.DateTime)reader["Time"],
                        Coords = reader["Coords"].ToString(),
                        Resources = (int)reader["Resources"],
                        TeamsAssigned = (int)reader["Teams_Assigned"]
                    });
                }
            }

            return responses;
        }

        public void AddResponse(ThreatResponse response)
        {
            string query = "INSERT INTO [Response] ([Threat_Ref], [Action_Type], [Status], [Date], [Time], [Coords], [Resources], [Teams_Assigned]) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            {
                command.Parameters.AddWithValue("?", response.ThreatId);
                command.Parameters.AddWithValue("?", response.ActionType);
                command.Parameters.AddWithValue("?", response.Status);
                command.Parameters.AddWithValue("?", response.Date);
                command.Parameters.AddWithValue("?", response.Time);
                command.Parameters.AddWithValue("?", response.Coords);
                command.Parameters.AddWithValue("?", response.Resources);
                command.Parameters.AddWithValue("?", response.TeamsAssigned);

                command.ExecuteNonQuery();
            }
        }

        public List<Resource> GetResources()
        {
            List<Resource> resources = new List<Resource>();
            string query = "SELECT * FROM [Resources] ORDER BY [Serial_Number] DESC";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            using (OleDbDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    resources.Add(new Resource
                    {
                        SerialNumber = (int)reader["Serial_Number"],
                        Type = reader["Type"].ToString(),
                        StorageLocation = reader["Storage_Location"].ToString(),
                        Amount = (int)reader["Amount"],
                        Availability = (bool)reader["Availability"],
                        Eta = (int)reader["ETA"],
                        Maintenance = reader["Maintenance"].ToString(),
                        AssignedTeams = (int)reader["Assigned_Teams"],
                        AssignedMission = (int)reader["Assigned_Mission"]
                    });
                }
            }

            return resources;
        }

        public void AddResource(Resource resource)
        {
            string query = "INSERT INTO [Resources] ([Type], [Storage_Location], [Amount], [Availability], [ETA], [Maintenance], [Assigned_Teams], [Assigned_Mission]) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            using (OleDbConnection connection = Connection.GetConnection())
            using (OleDbCommand command = new OleDbCommand(query, connection))
            {
                command.Parameters.AddWithValue("?", resource.Type);
                command.Parameters.AddWithValue("?", resource.StorageLocation);
                command.Parameters.AddWithValue("?", resource.Amount);
                command.Parameters.AddWithValue("?", resource.Availability);
                command.Parameters.AddWithValue("?", resource.Eta);
                command.Parameters.AddWithValue("?", resource.Maintenance);
                command.Parameters.AddWithValue("?", resource.AssignedTeams);
                command.Parameters.AddWithValue("?", resource.AssignedMission);

                command.ExecuteNonQuery();
            }
        }
    }
}

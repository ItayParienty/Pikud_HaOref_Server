using System;

namespace Pikud_HaOref
{
    public class Team
    {
        // Private fields
        private int _teamId;
        private string _department;
        private bool _availability;
        private int _eta;
        private string _maintenance;
        private string _location;
        private int _mission;
        private int _resourcesAssigned;

        // Empty constructor
        public Team() { }

        // Full constructor
        public Team(int teamId, string department, bool availability, int eta,
                    string maintenance, string location, int mission, int resourcesAssigned)
        {
            _teamId = teamId;
            _department = department;
            _availability = availability;
            _eta = eta;
            _maintenance = maintenance;
            _location = location;
            _mission = mission;
            _resourcesAssigned = resourcesAssigned;
        }

        // Properties
        public int TeamId { get { return _teamId; } set { _teamId = value; } }
        public string Department { get { return _department; } set { _department = value; } }
        public bool Availability { get { return _availability; } set { _availability = value; } }
        public int Eta { get { return _eta; } set { _eta = value; } }
        public string Maintenance { get { return _maintenance; } set { _maintenance = value; } }
        public string Location { get { return _location; } set { _location = value; } }
        public int Mission { get { return _mission; } set { _mission = value; } }
        public int ResourcesAssigned { get { return _resourcesAssigned; } set { _resourcesAssigned = value; } }
    }
}

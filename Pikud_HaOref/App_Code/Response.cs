using System;

namespace Pikud_HaOref
{
    public class Response
    {
        // Private fields
        private int _responseId;
        private int _threatId;
        private string _actionType;
        private string _status;
        private DateTime _date;
        private DateTime _time;
        private string _coords;
        private int _resources;
        private int _teamsAssigned;

        // Empty constructor
        public Response() { }

        // Full constructor
        public Response(int responseId, int threatId, string actionType, string status,
                        DateTime date, DateTime time, string coords, int resources, int teamsAssigned)
        {
            _responseId = responseId;
            _threatId = threatId;
            _actionType = actionType;
            _status = status;
            _date = date;
            _time = time;
            _coords = coords;
            _resources = resources;
            _teamsAssigned = teamsAssigned;
        }

        // Properties
        public int ResponseId { get { return _responseId; } set { _responseId = value; } }
        public int ThreatId { get { return _threatId; } set { _threatId = value; } }
        public string ActionType { get { return _actionType; } set { _actionType = value; } }
        public string Status { get { return _status; } set { _status = value; } }
        public DateTime Date { get { return _date; } set { _date = value; } }
        public DateTime Time { get { return _time; } set { _time = value; } }
        public string Coords { get { return _coords; } set { _coords = value; } }
        public int Resources { get { return _resources; } set { _resources = value; } }
        public int TeamsAssigned { get { return _teamsAssigned; } set { _teamsAssigned = value; } }
    }
}

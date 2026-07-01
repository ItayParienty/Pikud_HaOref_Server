using System;

namespace Pikud_HaOref
{
    public class Threat
    {
        // שדות פרטיים
        private int _threatId;
        private string _type;
        private DateTime _date;
        private DateTime _time;
        private string _city;
        private string _region;
        private string _severity;
        private string _status;

        // Empty Constructor
        public Threat() { }

        // Constructor
        public Threat(int threatId, string type, DateTime date, DateTime time, string city, string region, string severity, string status)
        {
            _threatId = threatId;
            _type = type;
            _date = date;
            _time = time;
            _city = city;
            _region = region;
            _severity = severity;
            _status = status;
        }

        // Properties
        public int ThreatId { get { return _threatId; } set { _threatId = value; } }
        public string Type { get { return _type; } set { _type = value; } }
        public DateTime Date { get { return _date; } set { _date = value; } }
        public DateTime Time { get { return _time; } set { _time = value; } }
        public string City { get { return _city; } set { _city = value; } }
        public string Region { get { return _region; } set { _region = value; } }
        public string Severity { get { return _severity; } set { _severity = value; } }
        public string Status { get { return _status; } set { _status = value; } }
    }
}
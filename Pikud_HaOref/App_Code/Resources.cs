using System;

namespace Pikud_HaOref
{
    public class Resources
    {
        // Private fields
        private int _resourceId;
        private string _type;
        private string _storageLocation;
        private int _amount;
        private bool _availability;
        private int _eta;
        private string _status;
        private string _maintenance;

        // Empty constructor
        public Resources() { }

        // Full constructor
        public Resources(int resourceId, string type, string storageLocation, int amount,
                         bool availability, int eta, string status, string maintenance)
        {
            _resourceId = resourceId;
            _type = type;
            _storageLocation = storageLocation;
            _amount = amount;
            _availability = availability;
            _eta = eta;
            _status = status;
            _maintenance = maintenance;
        }

        // Properties
        public int ResourceId { get { return _resourceId; } set { _resourceId = value; } }
        public string Type { get { return _type; } set { _type = value; } }
        public string StorageLocation { get { return _storageLocation; } set { _storageLocation = value; } }
        public int Amount { get { return _amount; } set { _amount = value; } }
        public bool Availability { get { return _availability; } set { _availability = value; } }
        public int Eta { get { return _eta; } set { _eta = value; } }
        public string Status { get { return _status; } set { _status = value; } }
        public string Maintenance { get { return _maintenance; } set { _maintenance = value; } }
    }
}

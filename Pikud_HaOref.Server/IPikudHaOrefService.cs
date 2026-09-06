using System.Collections.Generic;
using System.ServiceModel;

namespace PikudHaOref.Server
{
    // Defines every operation the client is allowed to call on the server
    [ServiceContract]
    public interface IPikudHaOrefService
    {
        [OperationContract]
        List<Threat> GetThreats();

        [OperationContract]
        void AddThreat(Threat threat);

        [OperationContract]
        string GetLatestKnownAlert();

        [OperationContract]
        void ResetDatabase();

        [OperationContract]
        List<EmergencyEvent> GetEvents();

        [OperationContract]
        void AddEvent(EmergencyEvent emergencyEvent);

        [OperationContract]
        List<Team> GetTeams();

        [OperationContract]
        void AddTeam(Team team);

        [OperationContract]
        List<ThreatResponse> GetResponses();

        [OperationContract]
        void AddResponse(ThreatResponse response);

        [OperationContract]
        List<Resource> GetResources();

        [OperationContract]
        void AddResource(Resource resource);
    }
}

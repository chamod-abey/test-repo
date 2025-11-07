import ballerina/ai;
import ballerina/log;

public function main() returns error? {
    do {
        ai:Document[]|ai:Document doc = check loader.load();
        check knowledgeBase.ingest(doc);
        log:printInfo("Ingestion completed");

    } on fail error e {
        log:printError("Error occurred", 'error = e);
        return e;
    }
}

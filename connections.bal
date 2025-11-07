import ballerina/ai;

final ai:TextDataLoader loader = check new ("resources/company-policy.md") ;
final ai:InMemoryVectorStore aiInmemoryvectorstore = check new ();
final ai:Wso2EmbeddingProvider aiWso2embeddingprovider = check ai:getDefaultEmbeddingProvider();
final ai:VectorKnowledgeBase knowledgeBase = new (aiInmemoryvectorstore, aiWso2embeddingprovider);

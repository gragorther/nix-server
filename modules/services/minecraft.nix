{ pkgs, ... }: {
  services.minecraft-server = {
    whitelist = {
      "1Mato_Potato" = "52529f8d-3423-496c-bddb-969bf59ad854";
      "4p0stol" = "301f85ad-00fb-461e-aeab-990f3e56dac5";
      "ARandomGuitar" = "07e77014-377c-4bdb-8517-02fc79d4fcba";
      "Alykell83" = "5fa0e4f0-e7f6-4915-97cd-c2a21ee15c0c";
      "AnikaPanika" = "e925c654-715f-308b-882c-80baea45f939";
      "F4B14N2" = "f20b27d2-70b9-48aa-a784-9a3db54259a3";
      "Ferrit123" = "de9a2a52-ac0a-4632-ac92-fc4bd87de03d";
      "GregorTacTac" = "298e74c4-0573-49d3-b054-493ef28ee8f9";
      "ICONIPUP" = "7be6b31e-f708-4806-a1bb-9172c8fc72ee";
      "ItsNotEma" = "c3428385-725f-49bf-9eb3-995b05fe5c09";
      "JonSLO" = "273dbcd4-52df-4c03-8034-46cfbccda484";
      "Kaos879" = "5ca2e714-f1c2-4e27-968b-e73687896530";
      "Linax505" = "2213a109-dc6e-42bc-871c-8a1bc2bfb38d";
      "M238" = "4231ffcd-b0ee-4140-9080-d1cfc337cfcd";
      "M368" = "1be3e637-605e-4a1f-bca5-36eb727f88e5";
      "Maksi_D_God" = "5d350eb0-3ac0-4050-bdda-ff15ba8896cf";
      "MatoPotato" = "d14d251f-434c-3b5e-8df6-ba0228359111";
      "NikDolf" = "2932327d-b09d-4b3a-a9f0-e0f61e8a89d3";
      "OUCH1234" = "9ec112cf-b243-42b7-bb78-b0a1f45758a9";
      "Pla1nsight_" = "d3c1fc47-421c-415c-8bc5-3e9d84362f4a";
      "PoldeThe2nd" = "f9f96df5-a71e-4b70-b404-dd2f428dcc64";
      "Popcet" = "8391b8b1-f9f0-44a3-a2b3-2398fd19e1cf";
      "Sigmon" = "f8816e36-dd29-4e58-93fc-d8392f7878e3";
      "SkiroBmx180" = "c73488b6-0512-4544-8735-9c640c6db5c3";
      "SpooderManus" = "fb40fa60-b688-4945-92c8-53d2ed62b219";
      "Squirre1King" = "3ab221b5-eb60-4cc1-b03e-22c4cfeddc7d";
      "SurfyCorgi" = "bf5910ea-698e-4efd-9322-d2a425a07665";
      "Tedi13" = "4f5c626b-a3e5-4b9c-a837-13054328af56";
      "TsuguXYZ" = "9acc9c56-7ed7-4b82-96bd-3b1f817ae5dd";
      "_Zyfor_" = "bc2ae807-4244-4bc3-a2e8-20175a3f50b8";
      "c_lxjisoo" = "d3559f84-a8db-4e79-a9d3-2c2bcdd07537";
      "ceburekbutburek" = "cd4ecb61-00ce-4eca-ab44-7a1ffb8a1639";
      "crtice" = "7ffef1ad-25ea-34c3-91f4-7af52c9f0084";
      "fortatech" = "32b7f535-19a5-4ddb-8e4d-8801b8ce2eb0";
      "freakyEldin" = "a896c836-1043-4ad0-b77e-580a3bdbd0e1";
      "gagaspace" = "3de49153-2135-478f-a86b-2922a1000f29";
      "martinr3b" = "39efd567-4048-4e5a-b6a0-9b8422e50099";
      "melkiorre" = "7e2f8679-92f2-4949-a063-390cf9df98cf";
      "mihdej" = "f806a92b-5e10-4995-8f33-2616922d05ca";
      "nikolus_pro" = "44d41ff2-c569-4c79-b931-a874dbb3b27b";
      "reso3000" = "414d0e5d-418f-4e89-bc29-fddf40607344";
      "saladmanboy" = "3958674f-d869-4e93-bad3-d1f7c7d2f2b8";
      "sigmapromajnkrft" = "5ebc5c1b-40e7-412d-9d1c-e70e649c289c";
      "vrtnar" = "dc5a0009-8af9-4e93-8b04-4c7ba6d2d382";
    };

    enable = true;
    eula = true;
    declarative = true;
    openFirewall = true;
    package = pkgs.minecraftServers.vanilla-26-4.overrideAttrs (_: {
      version = "26.4.1";

      src = pkgs.fetchurl {
        url = "https://piston-data.mojang.com/v1/objects/20079a472e74225dc17f924ae69eb7710b372f58/server.jar";
        sha1 = "20079a472e74225dc17f924ae69eb7710b372f58";
      };
    });
    jvmOpts = "-Xms16384M -Xmx16384M"; # --add-modules=jdk.incubator.vector -XX:+UseG1GC -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+UnlockDiagnosticVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=28 -XX:G1MaxNewSizePercent=50 -XX:G1HeapRegionSize=16M -XX:G1ReservePercent=15 -XX:G1MixedGCCountTarget=3 -XX:InitiatingHeapOccupancyPercent=20 -XX:G1MixedGCLiveThresholdPercent=90 -XX:SurvivorRatio=32 -XX:G1HeapWastePercent=5 -XX:+PerfDisableSharedMem -XX:G1SATBBufferEnqueueingThresholdPercent=30 -XX:G1ConcMarkStepDurationMillis=5 -XX:G1RSetUpdatingPauseTimePercent=0 -XX:+UseNUMA -XX:-DontCompileHugeMethods -XX:MaxNodeLimit=240000 -XX:NodeLimitFudgeFactor=8000 -XX:ReservedCodeCacheSize=400M -XX:NonNMethodCodeHeapSize=12M -XX:ProfiledCodeHeapSize=194M -XX:NonProfiledCodeHeapSize=194M -XX:NmethodSweepActivity=1 -XX:+UseCriticalJavaThreadPriority -XX:AllocatePrefetchStyle=3 -XX:+AlwaysActAsServerClassMachine -XX:+UseTransparentHugePages -XX:LargePageSizeInBytes=2M -XX:+UseLargePages -XX:+EagerJVMCI -XX:+UseStringDeduplication -XX:+UseAES -XX:+UseAESIntrinsics -XX:+UseFMA -XX:+UseLoopPredicate -XX:+RangeCheckElimination -XX:+OptimizeStringConcat -XX:+UseCompressedOops -XX:+UseThreadPriorities -XX:+OmitStackTraceInFastThrow -XX:+RewriteBytecodes -XX:+RewriteFrequentPairs -XX:+UseFPUForSpilling -XX:+UseFastStosb -XX:+UseNewLongLShift -XX:+UseVectorCmov -XX:+UseXMMForArrayCopy -XX:+UseXmmI2D -XX:+UseXmmI2F -XX:+UseXmmLoadAndClearUpper -XX:+UseXmmRegToRegMoveAll -XX:+EliminateLocks -XX:+DoEscapeAnalysis -XX:+AlignVector -XX:+OptimizeFill -XX:+EnableVectorSupport -XX:+UseCharacterCompareIntrinsics -XX:+UseCopySignIntrinsic -XX:+UseVectorStubs -XX:+UseFastJNIAccessors -XX:+UseInlineCaches -XX:+SegmentedCodeCache -XX:+UseCompactObjectHeaders -Djdk.nio.maxCachedBufferSize=262144 -Djdk.graal.UsePriorityInlining=true -Djdk.graal.Vectorization=true -Djdk.graal.OptDuplication=true -Djdk.graal.DetectInvertedLoopsAsCounted=true -Djdk.graal.LoopInversion=true -Djdk.graal.VectorizeHashes=true -Djdk.graal.EnterprisePartialUnroll=true -Djdk.graal.VectorizeSIMD=true -Djdk.graal.StripMineNonCountedLoops=true -Djdk.graal.SpeculativeGuardMovement=true -Djdk.graal.TuneInlinerExploration=1 -Djdk.graal.LoopRotation=true -Djdk.graal.CompilerConfiguration=enterprise ";
    serverProperties = {

      white-list = true;
      enforce-whitelist = true;
      difficulty = "hard";
      allow-flight = true;
      gamemode = "survival";
      initial-enabled-packs = "vanilla,bundle,trade_rebalance,update_1_21,minecart_improvements";
      motd = "LP, Gregor Podjed";
      view-distance = 16;
      simulation-distance = 8;
      spawn-protection = 0;
    };
  };
}

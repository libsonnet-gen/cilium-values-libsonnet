{
  affinity: {
    podAntiAffinity: {
      // Transforms each element using the function f.
      mapRequiredDuringSchedulingIgnoredDuringExecution(f): { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } },
      // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
      requiredDuringSchedulingIgnoredDuringExecution: {
        labelSelector: {
          matchLabels: {
            withK8sApp(k8sApp): { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } },
          },
          withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
        },
        withLabelSelector(labelSelector): { labelSelector: labelSelector },
        // **Note:** This function merges passed data with existing values
        withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
        withTopologyKey(topologyKey): { topologyKey: topologyKey },
      },
      withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } },
      // **Note:** This function appends passed data to existing values
      withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } },
    },
    withPodAntiAffinity(podAntiAffinity): { affinity+: { podAntiAffinity: podAntiAffinity } },
    // **Note:** This function merges passed data with existing values
    withPodAntiAffinityMixin(podAntiAffinity): { affinity+: { podAntiAffinity+: podAntiAffinity } },
  },
  aksbyocni: {
    withEnabled(enabled): { aksbyocni+: { enabled: enabled } },
  },
  alibabacloud: {
    nodeSpec: {
      // Transforms each element using the function f.
      mapSecurityGroupTags(f): { alibabacloud+: { nodeSpec+: { securityGroupTags: std.map(f, super.securityGroupTags) } } },
      // Transforms each element using the function f.
      mapSecurityGroups(f): { alibabacloud+: { nodeSpec+: { securityGroups: std.map(f, super.securityGroups) } } },
      // Transforms each element using the function f.
      mapVSwitchTags(f): { alibabacloud+: { nodeSpec+: { vSwitchTags: std.map(f, super.vSwitchTags) } } },
      // Transforms each element using the function f.
      mapVSwitches(f): { alibabacloud+: { nodeSpec+: { vSwitches: std.map(f, super.vSwitches) } } },
      withSecurityGroupTags(securityGroupTags): { alibabacloud+: { nodeSpec+: { securityGroupTags: if std.isArray(v=securityGroupTags) then securityGroupTags else [securityGroupTags] } } },
      // **Note:** This function appends passed data to existing values
      withSecurityGroupTagsMixin(securityGroupTags): { alibabacloud+: { nodeSpec+: { securityGroupTags+: if std.isArray(v=securityGroupTags) then securityGroupTags else [securityGroupTags] } } },
      withSecurityGroups(securityGroups): { alibabacloud+: { nodeSpec+: { securityGroups: if std.isArray(v=securityGroups) then securityGroups else [securityGroups] } } },
      // **Note:** This function appends passed data to existing values
      withSecurityGroupsMixin(securityGroups): { alibabacloud+: { nodeSpec+: { securityGroups+: if std.isArray(v=securityGroups) then securityGroups else [securityGroups] } } },
      withVSwitchTags(vSwitchTags): { alibabacloud+: { nodeSpec+: { vSwitchTags: if std.isArray(v=vSwitchTags) then vSwitchTags else [vSwitchTags] } } },
      // **Note:** This function appends passed data to existing values
      withVSwitchTagsMixin(vSwitchTags): { alibabacloud+: { nodeSpec+: { vSwitchTags+: if std.isArray(v=vSwitchTags) then vSwitchTags else [vSwitchTags] } } },
      withVSwitches(vSwitches): { alibabacloud+: { nodeSpec+: { vSwitches: if std.isArray(v=vSwitches) then vSwitches else [vSwitches] } } },
      // **Note:** This function appends passed data to existing values
      withVSwitchesMixin(vSwitches): { alibabacloud+: { nodeSpec+: { vSwitches+: if std.isArray(v=vSwitches) then vSwitches else [vSwitches] } } },
    },
    withEnabled(enabled): { alibabacloud+: { enabled: enabled } },
    withNodeSpec(nodeSpec): { alibabacloud+: { nodeSpec: nodeSpec } },
    // **Note:** This function merges passed data with existing values
    withNodeSpecMixin(nodeSpec): { alibabacloud+: { nodeSpec+: nodeSpec } },
  },
  authentication: {
    mutual: {
      spire: {
        install: {
          agent: {
            image: {
              withDigest(digest): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { digest: digest } } } } } } },
              withOverride(override): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { override: override } } } } } } },
              withPullPolicy(pullPolicy): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { pullPolicy: pullPolicy } } } } } } },
              withRepository(repository): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { repository: repository } } } } } } },
              withTag(tag): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { tag: tag } } } } } } },
              withUseDigest(useDigest): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: { useDigest: useDigest } } } } } } },
            },
            // Transforms each element using the function f.
            mapTolerations(f): { authentication+: { mutual+: { spire+: { install+: { agent+: { tolerations: std.map(f, super.tolerations) } } } } } },
            serviceAccount: {
              withCreate(create): { authentication+: { mutual+: { spire+: { install+: { agent+: { serviceAccount+: { create: create } } } } } } },
              withName(name): { authentication+: { mutual+: { spire+: { install+: { agent+: { serviceAccount+: { name: name } } } } } } },
            },
            // Helpers to construct a single item of `tolerations`.
            tolerations: {
              withEffect(effect): { effect: effect },
              withKey(key): { key: key },
              withOperator(operator): { operator: operator },
              withValue(value): { value: value },
            },
            withAffinity(affinity): { authentication+: { mutual+: { spire+: { install+: { agent+: { affinity: affinity } } } } } },
            // **Note:** This function merges passed data with existing values
            withAffinityMixin(affinity): { authentication+: { mutual+: { spire+: { install+: { agent+: { affinity+: affinity } } } } } },
            withAnnotations(annotations): { authentication+: { mutual+: { spire+: { install+: { agent+: { annotations: annotations } } } } } },
            // **Note:** This function merges passed data with existing values
            withAnnotationsMixin(annotations): { authentication+: { mutual+: { spire+: { install+: { agent+: { annotations+: annotations } } } } } },
            withImage(image): { authentication+: { mutual+: { spire+: { install+: { agent+: { image: image } } } } } },
            // **Note:** This function merges passed data with existing values
            withImageMixin(image): { authentication+: { mutual+: { spire+: { install+: { agent+: { image+: image } } } } } },
            withLabels(labels): { authentication+: { mutual+: { spire+: { install+: { agent+: { labels: labels } } } } } },
            // **Note:** This function merges passed data with existing values
            withLabelsMixin(labels): { authentication+: { mutual+: { spire+: { install+: { agent+: { labels+: labels } } } } } },
            withNodeSelector(nodeSelector): { authentication+: { mutual+: { spire+: { install+: { agent+: { nodeSelector: nodeSelector } } } } } },
            // **Note:** This function merges passed data with existing values
            withNodeSelectorMixin(nodeSelector): { authentication+: { mutual+: { spire+: { install+: { agent+: { nodeSelector+: nodeSelector } } } } } },
            withPodSecurityContext(podSecurityContext): { authentication+: { mutual+: { spire+: { install+: { agent+: { podSecurityContext: podSecurityContext } } } } } },
            // **Note:** This function merges passed data with existing values
            withPodSecurityContextMixin(podSecurityContext): { authentication+: { mutual+: { spire+: { install+: { agent+: { podSecurityContext+: podSecurityContext } } } } } },
            withPriorityClassName(priorityClassName): { authentication+: { mutual+: { spire+: { install+: { agent+: { priorityClassName: priorityClassName } } } } } },
            withResources(resources): { authentication+: { mutual+: { spire+: { install+: { agent+: { resources: resources } } } } } },
            // **Note:** This function merges passed data with existing values
            withResourcesMixin(resources): { authentication+: { mutual+: { spire+: { install+: { agent+: { resources+: resources } } } } } },
            withSecurityContext(securityContext): { authentication+: { mutual+: { spire+: { install+: { agent+: { securityContext: securityContext } } } } } },
            // **Note:** This function merges passed data with existing values
            withSecurityContextMixin(securityContext): { authentication+: { mutual+: { spire+: { install+: { agent+: { securityContext+: securityContext } } } } } },
            withServiceAccount(serviceAccount): { authentication+: { mutual+: { spire+: { install+: { agent+: { serviceAccount: serviceAccount } } } } } },
            // **Note:** This function merges passed data with existing values
            withServiceAccountMixin(serviceAccount): { authentication+: { mutual+: { spire+: { install+: { agent+: { serviceAccount+: serviceAccount } } } } } },
            withSkipKubeletVerification(skipKubeletVerification): { authentication+: { mutual+: { spire+: { install+: { agent+: { skipKubeletVerification: skipKubeletVerification } } } } } },
            withTolerations(tolerations): { authentication+: { mutual+: { spire+: { install+: { agent+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } } } },
            // **Note:** This function appends passed data to existing values
            withTolerationsMixin(tolerations): { authentication+: { mutual+: { spire+: { install+: { agent+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } } } },
          },
          initImage: {
            withDigest(digest): { authentication+: { mutual+: { spire+: { install+: { initImage+: { digest: digest } } } } } },
            withOverride(override): { authentication+: { mutual+: { spire+: { install+: { initImage+: { override: override } } } } } },
            withPullPolicy(pullPolicy): { authentication+: { mutual+: { spire+: { install+: { initImage+: { pullPolicy: pullPolicy } } } } } },
            withRepository(repository): { authentication+: { mutual+: { spire+: { install+: { initImage+: { repository: repository } } } } } },
            withTag(tag): { authentication+: { mutual+: { spire+: { install+: { initImage+: { tag: tag } } } } } },
            withUseDigest(useDigest): { authentication+: { mutual+: { spire+: { install+: { initImage+: { useDigest: useDigest } } } } } },
          },
          server: {
            ca: {
              subject: {
                withCommonName(commonName): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { subject+: { commonName: commonName } } } } } } } },
                withCountry(country): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { subject+: { country: country } } } } } } } },
                withOrganization(organization): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { subject+: { organization: organization } } } } } } } },
              },
              withKeyType(keyType): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { keyType: keyType } } } } } } },
              withSubject(subject): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { subject: subject } } } } } } },
              // **Note:** This function merges passed data with existing values
              withSubjectMixin(subject): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: { subject+: subject } } } } } } },
            },
            dataStorage: {
              withAccessMode(accessMode): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage+: { accessMode: accessMode } } } } } } },
              withEnabled(enabled): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage+: { enabled: enabled } } } } } } },
              withSize(size): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage+: { size: size } } } } } } },
              withStorageClass(storageClass): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage+: { storageClass: storageClass } } } } } } },
            },
            image: {
              withDigest(digest): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { digest: digest } } } } } } },
              withOverride(override): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { override: override } } } } } } },
              withPullPolicy(pullPolicy): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { pullPolicy: pullPolicy } } } } } } },
              withRepository(repository): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { repository: repository } } } } } } },
              withTag(tag): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { tag: tag } } } } } } },
              withUseDigest(useDigest): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: { useDigest: useDigest } } } } } } },
            },
            // Transforms each element using the function f.
            mapInitContainers(f): { authentication+: { mutual+: { spire+: { install+: { server+: { initContainers: std.map(f, super.initContainers) } } } } } },
            // Transforms each element using the function f.
            mapTolerations(f): { authentication+: { mutual+: { spire+: { install+: { server+: { tolerations: std.map(f, super.tolerations) } } } } } },
            service: {
              withAnnotations(annotations): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: { annotations: annotations } } } } } } },
              // **Note:** This function merges passed data with existing values
              withAnnotationsMixin(annotations): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: { annotations+: annotations } } } } } } },
              withLabels(labels): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: { labels: labels } } } } } } },
              // **Note:** This function merges passed data with existing values
              withLabelsMixin(labels): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: { labels+: labels } } } } } } },
              withType(type): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: { type: type } } } } } } },
            },
            serviceAccount: {
              withCreate(create): { authentication+: { mutual+: { spire+: { install+: { server+: { serviceAccount+: { create: create } } } } } } },
              withName(name): { authentication+: { mutual+: { spire+: { install+: { server+: { serviceAccount+: { name: name } } } } } } },
            },
            withAffinity(affinity): { authentication+: { mutual+: { spire+: { install+: { server+: { affinity: affinity } } } } } },
            // **Note:** This function merges passed data with existing values
            withAffinityMixin(affinity): { authentication+: { mutual+: { spire+: { install+: { server+: { affinity+: affinity } } } } } },
            withAnnotations(annotations): { authentication+: { mutual+: { spire+: { install+: { server+: { annotations: annotations } } } } } },
            // **Note:** This function merges passed data with existing values
            withAnnotationsMixin(annotations): { authentication+: { mutual+: { spire+: { install+: { server+: { annotations+: annotations } } } } } },
            withCa(ca): { authentication+: { mutual+: { spire+: { install+: { server+: { ca: ca } } } } } },
            // **Note:** This function merges passed data with existing values
            withCaMixin(ca): { authentication+: { mutual+: { spire+: { install+: { server+: { ca+: ca } } } } } },
            withDataStorage(dataStorage): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage: dataStorage } } } } } },
            // **Note:** This function merges passed data with existing values
            withDataStorageMixin(dataStorage): { authentication+: { mutual+: { spire+: { install+: { server+: { dataStorage+: dataStorage } } } } } },
            withImage(image): { authentication+: { mutual+: { spire+: { install+: { server+: { image: image } } } } } },
            // **Note:** This function merges passed data with existing values
            withImageMixin(image): { authentication+: { mutual+: { spire+: { install+: { server+: { image+: image } } } } } },
            withInitContainers(initContainers): { authentication+: { mutual+: { spire+: { install+: { server+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } } } } } },
            // **Note:** This function appends passed data to existing values
            withInitContainersMixin(initContainers): { authentication+: { mutual+: { spire+: { install+: { server+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } } } } } },
            withLabels(labels): { authentication+: { mutual+: { spire+: { install+: { server+: { labels: labels } } } } } },
            // **Note:** This function merges passed data with existing values
            withLabelsMixin(labels): { authentication+: { mutual+: { spire+: { install+: { server+: { labels+: labels } } } } } },
            withNodeSelector(nodeSelector): { authentication+: { mutual+: { spire+: { install+: { server+: { nodeSelector: nodeSelector } } } } } },
            // **Note:** This function merges passed data with existing values
            withNodeSelectorMixin(nodeSelector): { authentication+: { mutual+: { spire+: { install+: { server+: { nodeSelector+: nodeSelector } } } } } },
            withPodSecurityContext(podSecurityContext): { authentication+: { mutual+: { spire+: { install+: { server+: { podSecurityContext: podSecurityContext } } } } } },
            // **Note:** This function merges passed data with existing values
            withPodSecurityContextMixin(podSecurityContext): { authentication+: { mutual+: { spire+: { install+: { server+: { podSecurityContext+: podSecurityContext } } } } } },
            withPriorityClassName(priorityClassName): { authentication+: { mutual+: { spire+: { install+: { server+: { priorityClassName: priorityClassName } } } } } },
            withResources(resources): { authentication+: { mutual+: { spire+: { install+: { server+: { resources: resources } } } } } },
            // **Note:** This function merges passed data with existing values
            withResourcesMixin(resources): { authentication+: { mutual+: { spire+: { install+: { server+: { resources+: resources } } } } } },
            withSecurityContext(securityContext): { authentication+: { mutual+: { spire+: { install+: { server+: { securityContext: securityContext } } } } } },
            // **Note:** This function merges passed data with existing values
            withSecurityContextMixin(securityContext): { authentication+: { mutual+: { spire+: { install+: { server+: { securityContext+: securityContext } } } } } },
            withService(service): { authentication+: { mutual+: { spire+: { install+: { server+: { service: service } } } } } },
            withServiceAccount(serviceAccount): { authentication+: { mutual+: { spire+: { install+: { server+: { serviceAccount: serviceAccount } } } } } },
            // **Note:** This function merges passed data with existing values
            withServiceAccountMixin(serviceAccount): { authentication+: { mutual+: { spire+: { install+: { server+: { serviceAccount+: serviceAccount } } } } } },
            // **Note:** This function merges passed data with existing values
            withServiceMixin(service): { authentication+: { mutual+: { spire+: { install+: { server+: { service+: service } } } } } },
            withTolerations(tolerations): { authentication+: { mutual+: { spire+: { install+: { server+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } } } },
            // **Note:** This function appends passed data to existing values
            withTolerationsMixin(tolerations): { authentication+: { mutual+: { spire+: { install+: { server+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } } } },
          },
          withAgent(agent): { authentication+: { mutual+: { spire+: { install+: { agent: agent } } } } },
          // **Note:** This function merges passed data with existing values
          withAgentMixin(agent): { authentication+: { mutual+: { spire+: { install+: { agent+: agent } } } } },
          withEnabled(enabled): { authentication+: { mutual+: { spire+: { install+: { enabled: enabled } } } } },
          withExistingNamespace(existingNamespace): { authentication+: { mutual+: { spire+: { install+: { existingNamespace: existingNamespace } } } } },
          withInitImage(initImage): { authentication+: { mutual+: { spire+: { install+: { initImage: initImage } } } } },
          // **Note:** This function merges passed data with existing values
          withInitImageMixin(initImage): { authentication+: { mutual+: { spire+: { install+: { initImage+: initImage } } } } },
          withNamespace(namespace): { authentication+: { mutual+: { spire+: { install+: { namespace: namespace } } } } },
          withServer(server): { authentication+: { mutual+: { spire+: { install+: { server: server } } } } },
          // **Note:** This function merges passed data with existing values
          withServerMixin(server): { authentication+: { mutual+: { spire+: { install+: { server+: server } } } } },
        },
        withAdminSocketPath(adminSocketPath): { authentication+: { mutual+: { spire+: { adminSocketPath: adminSocketPath } } } },
        withAgentSocketPath(agentSocketPath): { authentication+: { mutual+: { spire+: { agentSocketPath: agentSocketPath } } } },
        withAnnotations(annotations): { authentication+: { mutual+: { spire+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { authentication+: { mutual+: { spire+: { annotations+: annotations } } } },
        withConnectionTimeout(connectionTimeout): { authentication+: { mutual+: { spire+: { connectionTimeout: connectionTimeout } } } },
        withEnabled(enabled): { authentication+: { mutual+: { spire+: { enabled: enabled } } } },
        withInstall(install): { authentication+: { mutual+: { spire+: { install: install } } } },
        // **Note:** This function merges passed data with existing values
        withInstallMixin(install): { authentication+: { mutual+: { spire+: { install+: install } } } },
        withServerAddress(serverAddress): { authentication+: { mutual+: { spire+: { serverAddress: serverAddress } } } },
        withTrustDomain(trustDomain): { authentication+: { mutual+: { spire+: { trustDomain: trustDomain } } } },
      },
      withConnectTimeout(connectTimeout): { authentication+: { mutual+: { connectTimeout: connectTimeout } } },
      withPort(port): { authentication+: { mutual+: { port: port } } },
      withSpire(spire): { authentication+: { mutual+: { spire: spire } } },
      // **Note:** This function merges passed data with existing values
      withSpireMixin(spire): { authentication+: { mutual+: { spire+: spire } } },
    },
    withEnabled(enabled): { authentication+: { enabled: enabled } },
    withGcInterval(gcInterval): { authentication+: { gcInterval: gcInterval } },
    withMutual(mutual): { authentication+: { mutual: mutual } },
    // **Note:** This function merges passed data with existing values
    withMutualMixin(mutual): { authentication+: { mutual+: mutual } },
    withQueueSize(queueSize): { authentication+: { queueSize: queueSize } },
    withRotatedIdentitiesQueueSize(rotatedIdentitiesQueueSize): { authentication+: { rotatedIdentitiesQueueSize: rotatedIdentitiesQueueSize } },
  },
  azure: {
    nodeSpec: {
      withAzureInterfaceName(azureInterfaceName): { azure+: { nodeSpec+: { azureInterfaceName: azureInterfaceName } } },
    },
    withEnabled(enabled): { azure+: { enabled: enabled } },
    withNodeSpec(nodeSpec): { azure+: { nodeSpec: nodeSpec } },
    // **Note:** This function merges passed data with existing values
    withNodeSpecMixin(nodeSpec): { azure+: { nodeSpec+: nodeSpec } },
  },
  bandwidthManager: {
    withBbr(bbr): { bandwidthManager+: { bbr: bbr } },
    withBbrHostNamespaceOnly(bbrHostNamespaceOnly): { bandwidthManager+: { bbrHostNamespaceOnly: bbrHostNamespaceOnly } },
    withEnabled(enabled): { bandwidthManager+: { enabled: enabled } },
  },
  bgpControlPlane: {
    legacyOriginAttribute: {
      withEnabled(enabled): { bgpControlPlane+: { legacyOriginAttribute+: { enabled: enabled } } },
    },
    routerIDAllocation: {
      withIpPool(ipPool): { bgpControlPlane+: { routerIDAllocation+: { ipPool: ipPool } } },
      withMode(mode): { bgpControlPlane+: { routerIDAllocation+: { mode: mode } } },
    },
    secretsNamespace: {
      withCreate(create): { bgpControlPlane+: { secretsNamespace+: { create: create } } },
      withName(name): { bgpControlPlane+: { secretsNamespace+: { name: name } } },
    },
    statusReport: {
      withEnabled(enabled): { bgpControlPlane+: { statusReport+: { enabled: enabled } } },
    },
    withEnabled(enabled): { bgpControlPlane+: { enabled: enabled } },
    withLegacyOriginAttribute(legacyOriginAttribute): { bgpControlPlane+: { legacyOriginAttribute: legacyOriginAttribute } },
    // **Note:** This function merges passed data with existing values
    withLegacyOriginAttributeMixin(legacyOriginAttribute): { bgpControlPlane+: { legacyOriginAttribute+: legacyOriginAttribute } },
    withRouterIDAllocation(routerIDAllocation): { bgpControlPlane+: { routerIDAllocation: routerIDAllocation } },
    // **Note:** This function merges passed data with existing values
    withRouterIDAllocationMixin(routerIDAllocation): { bgpControlPlane+: { routerIDAllocation+: routerIDAllocation } },
    withSecretsNamespace(secretsNamespace): { bgpControlPlane+: { secretsNamespace: secretsNamespace } },
    // **Note:** This function merges passed data with existing values
    withSecretsNamespaceMixin(secretsNamespace): { bgpControlPlane+: { secretsNamespace+: secretsNamespace } },
    withStatusReport(statusReport): { bgpControlPlane+: { statusReport: statusReport } },
    // **Note:** This function merges passed data with existing values
    withStatusReportMixin(statusReport): { bgpControlPlane+: { statusReport+: statusReport } },
  },
  bpf: {
    autoMount: {
      withEnabled(enabled): { bpf+: { autoMount+: { enabled: enabled } } },
    },
    distributedLRU: {
      withEnabled(enabled): { bpf+: { distributedLRU+: { enabled: enabled } } },
    },
    events: {
      default: {
        withBurstLimit(burstLimit): { bpf+: { events+: { default+: { burstLimit: burstLimit } } } },
        withRateLimit(rateLimit): { bpf+: { events+: { default+: { rateLimit: rateLimit } } } },
      },
      drop: {
        withEnabled(enabled): { bpf+: { events+: { drop+: { enabled: enabled } } } },
      },
      policyVerdict: {
        withEnabled(enabled): { bpf+: { events+: { policyVerdict+: { enabled: enabled } } } },
      },
      trace: {
        withEnabled(enabled): { bpf+: { events+: { trace+: { enabled: enabled } } } },
      },
      withDefault(default): { bpf+: { events+: { default: default } } },
      // **Note:** This function merges passed data with existing values
      withDefaultMixin(default): { bpf+: { events+: { default+: default } } },
      withDrop(drop): { bpf+: { events+: { drop: drop } } },
      // **Note:** This function merges passed data with existing values
      withDropMixin(drop): { bpf+: { events+: { drop+: drop } } },
      withPolicyVerdict(policyVerdict): { bpf+: { events+: { policyVerdict: policyVerdict } } },
      // **Note:** This function merges passed data with existing values
      withPolicyVerdictMixin(policyVerdict): { bpf+: { events+: { policyVerdict+: policyVerdict } } },
      withTrace(trace): { bpf+: { events+: { trace: trace } } },
      // **Note:** This function merges passed data with existing values
      withTraceMixin(trace): { bpf+: { events+: { trace+: trace } } },
    },
    // Transforms each element using the function f.
    mapVlanBypass(f): { bpf+: { vlanBypass: std.map(f, super.vlanBypass) } },
    withAuthMapMax(authMapMax): { bpf+: { authMapMax: authMapMax } },
    withAutoMount(autoMount): { bpf+: { autoMount: autoMount } },
    // **Note:** This function merges passed data with existing values
    withAutoMountMixin(autoMount): { bpf+: { autoMount+: autoMount } },
    withCtAccounting(ctAccounting): { bpf+: { ctAccounting: ctAccounting } },
    withCtAnyMax(ctAnyMax): { bpf+: { ctAnyMax: ctAnyMax } },
    withCtTcpMax(ctTcpMax): { bpf+: { ctTcpMax: ctTcpMax } },
    withDatapathMode(datapathMode): { bpf+: { datapathMode: datapathMode } },
    withDisableExternalIPMitigation(disableExternalIPMitigation): { bpf+: { disableExternalIPMitigation: disableExternalIPMitigation } },
    withDistributedLRU(distributedLRU): { bpf+: { distributedLRU: distributedLRU } },
    // **Note:** This function merges passed data with existing values
    withDistributedLRUMixin(distributedLRU): { bpf+: { distributedLRU+: distributedLRU } },
    withEnableTCX(enableTCX): { bpf+: { enableTCX: enableTCX } },
    withEvents(events): { bpf+: { events: events } },
    // **Note:** This function merges passed data with existing values
    withEventsMixin(events): { bpf+: { events+: events } },
    withHostLegacyRouting(hostLegacyRouting): { bpf+: { hostLegacyRouting: hostLegacyRouting } },
    withLbAlgorithmAnnotation(lbAlgorithmAnnotation): { bpf+: { lbAlgorithmAnnotation: lbAlgorithmAnnotation } },
    withLbExternalClusterIP(lbExternalClusterIP): { bpf+: { lbExternalClusterIP: lbExternalClusterIP } },
    withLbMapMax(lbMapMax): { bpf+: { lbMapMax: lbMapMax } },
    withLbModeAnnotation(lbModeAnnotation): { bpf+: { lbModeAnnotation: lbModeAnnotation } },
    withLbSourceRangeAllTypes(lbSourceRangeAllTypes): { bpf+: { lbSourceRangeAllTypes: lbSourceRangeAllTypes } },
    withMapDynamicSizeRatio(mapDynamicSizeRatio): { bpf+: { mapDynamicSizeRatio: mapDynamicSizeRatio } },
    withMasquerade(masquerade): { bpf+: { masquerade: masquerade } },
    withMonitorAggregation(monitorAggregation): { bpf+: { monitorAggregation: monitorAggregation } },
    withMonitorFlags(monitorFlags): { bpf+: { monitorFlags: monitorFlags } },
    withMonitorInterval(monitorInterval): { bpf+: { monitorInterval: monitorInterval } },
    withMonitorTraceIPOption(monitorTraceIPOption): { bpf+: { monitorTraceIPOption: monitorTraceIPOption } },
    withNatMax(natMax): { bpf+: { natMax: natMax } },
    withNeighMax(neighMax): { bpf+: { neighMax: neighMax } },
    withNodeMapMax(nodeMapMax): { bpf+: { nodeMapMax: nodeMapMax } },
    withPolicyMapMax(policyMapMax): { bpf+: { policyMapMax: policyMapMax } },
    withPolicyMapPressureMetricsThreshold(policyMapPressureMetricsThreshold): { bpf+: { policyMapPressureMetricsThreshold: policyMapPressureMetricsThreshold } },
    withPolicyStatsMapMax(policyStatsMapMax): { bpf+: { policyStatsMapMax: policyStatsMapMax } },
    withPreallocateMaps(preallocateMaps): { bpf+: { preallocateMaps: preallocateMaps } },
    withRoot(root): { bpf+: { root: root } },
    withTproxy(tproxy): { bpf+: { tproxy: tproxy } },
    withVlanBypass(vlanBypass): { bpf+: { vlanBypass: if std.isArray(v=vlanBypass) then vlanBypass else [vlanBypass] } },
    // **Note:** This function appends passed data to existing values
    withVlanBypassMixin(vlanBypass): { bpf+: { vlanBypass+: if std.isArray(v=vlanBypass) then vlanBypass else [vlanBypass] } },
  },
  certgen: {
    annotations: {
      withCronJob(cronJob): { certgen+: { annotations+: { cronJob: cronJob } } },
      // **Note:** This function merges passed data with existing values
      withCronJobMixin(cronJob): { certgen+: { annotations+: { cronJob+: cronJob } } },
      withJob(job): { certgen+: { annotations+: { job: job } } },
      // **Note:** This function merges passed data with existing values
      withJobMixin(job): { certgen+: { annotations+: { job+: job } } },
    },
    cronJob: {
      withFailedJobsHistoryLimit(failedJobsHistoryLimit): { certgen+: { cronJob+: { failedJobsHistoryLimit: failedJobsHistoryLimit } } },
      withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { certgen+: { cronJob+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } } },
    },
    image: {
      withDigest(digest): { certgen+: { image+: { digest: digest } } },
      withOverride(override): { certgen+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { certgen+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { certgen+: { image+: { repository: repository } } },
      withTag(tag): { certgen+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { certgen+: { image+: { useDigest: useDigest } } },
    },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { certgen+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { certgen+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { certgen+: { tolerations: std.map(f, super.tolerations) } },
    withAffinity(affinity): { certgen+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { certgen+: { affinity+: affinity } },
    withAnnotations(annotations): { certgen+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { certgen+: { annotations+: annotations } },
    withCronJob(cronJob): { certgen+: { cronJob: cronJob } },
    // **Note:** This function merges passed data with existing values
    withCronJobMixin(cronJob): { certgen+: { cronJob+: cronJob } },
    withEnforceCAValidityThroughoutLeavesDuration(enforceCAValidityThroughoutLeavesDuration): { certgen+: { enforceCAValidityThroughoutLeavesDuration: enforceCAValidityThroughoutLeavesDuration } },
    withExtraVolumeMounts(extraVolumeMounts): { certgen+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { certgen+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { certgen+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { certgen+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withGenerateCA(generateCA): { certgen+: { generateCA: generateCA } },
    withImage(image): { certgen+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { certgen+: { image+: image } },
    withNodeSelector(nodeSelector): { certgen+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { certgen+: { nodeSelector+: nodeSelector } },
    withPodLabels(podLabels): { certgen+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { certgen+: { podLabels+: podLabels } },
    withPriorityClassName(priorityClassName): { certgen+: { priorityClassName: priorityClassName } },
    withResources(resources): { certgen+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { certgen+: { resources+: resources } },
    withTolerations(tolerations): { certgen+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { certgen+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { certgen+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
  },
  cgroup: {
    autoMount: {
      withEnabled(enabled): { cgroup+: { autoMount+: { enabled: enabled } } },
      withResources(resources): { cgroup+: { autoMount+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { cgroup+: { autoMount+: { resources+: resources } } },
    },
    withAutoMount(autoMount): { cgroup+: { autoMount: autoMount } },
    // **Note:** This function merges passed data with existing values
    withAutoMountMixin(autoMount): { cgroup+: { autoMount+: autoMount } },
    withHostRoot(hostRoot): { cgroup+: { hostRoot: hostRoot } },
  },
  ciliumEndpointSlice: {
    // Transforms each element using the function f.
    mapRateLimits(f): { ciliumEndpointSlice+: { rateLimits: std.map(f, super.rateLimits) } },
    // Helpers to construct a single item of `rateLimits`.
    rateLimits: {
      withBurst(burst): { burst: burst },
      withLimit(limit): { limit: limit },
      withNodes(nodes): { nodes: nodes },
    },
    withEnabled(enabled): { ciliumEndpointSlice+: { enabled: enabled } },
    withRateLimits(rateLimits): { ciliumEndpointSlice+: { rateLimits: if std.isArray(v=rateLimits) then rateLimits else [rateLimits] } },
    // **Note:** This function appends passed data to existing values
    withRateLimitsMixin(rateLimits): { ciliumEndpointSlice+: { rateLimits+: if std.isArray(v=rateLimits) then rateLimits else [rateLimits] } },
  },
  cluster: {
    withId(id): { cluster+: { id: id } },
    withName(name): { cluster+: { name: name } },
  },
  clustermesh: {
    apiserver: {
      affinity: {
        podAntiAffinity: {
          // Transforms each element using the function f.
          mapPreferredDuringSchedulingIgnoredDuringExecution(f): { clustermesh+: { apiserver+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: std.map(f, super.preferredDuringSchedulingIgnoredDuringExecution) } } } } },
          // Helpers to construct a single item of `preferredDuringSchedulingIgnoredDuringExecution`.
          preferredDuringSchedulingIgnoredDuringExecution: {
            podAffinityTerm: {
              labelSelector: {
                matchLabels: {
                  withK8sApp(k8sApp): { podAffinityTerm+: { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } } },
                },
                withMatchLabels(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels: matchLabels } } },
                // **Note:** This function merges passed data with existing values
                withMatchLabelsMixin(matchLabels): { podAffinityTerm+: { labelSelector+: { matchLabels+: matchLabels } } },
              },
              withLabelSelector(labelSelector): { podAffinityTerm+: { labelSelector: labelSelector } },
              // **Note:** This function merges passed data with existing values
              withLabelSelectorMixin(labelSelector): { podAffinityTerm+: { labelSelector+: labelSelector } },
              withTopologyKey(topologyKey): { podAffinityTerm+: { topologyKey: topologyKey } },
            },
            withPodAffinityTerm(podAffinityTerm): { podAffinityTerm: podAffinityTerm },
            // **Note:** This function merges passed data with existing values
            withPodAffinityTermMixin(podAffinityTerm): { podAffinityTerm+: podAffinityTerm },
            withWeight(weight): { weight: weight },
          },
          withPreferredDuringSchedulingIgnoredDuringExecution(preferredDuringSchedulingIgnoredDuringExecution): { clustermesh+: { apiserver+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } } },
          // **Note:** This function appends passed data to existing values
          withPreferredDuringSchedulingIgnoredDuringExecutionMixin(preferredDuringSchedulingIgnoredDuringExecution): { clustermesh+: { apiserver+: { affinity+: { podAntiAffinity+: { preferredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=preferredDuringSchedulingIgnoredDuringExecution) then preferredDuringSchedulingIgnoredDuringExecution else [preferredDuringSchedulingIgnoredDuringExecution] } } } } },
        },
        withPodAntiAffinity(podAntiAffinity): { clustermesh+: { apiserver+: { affinity+: { podAntiAffinity: podAntiAffinity } } } },
        // **Note:** This function merges passed data with existing values
        withPodAntiAffinityMixin(podAntiAffinity): { clustermesh+: { apiserver+: { affinity+: { podAntiAffinity+: podAntiAffinity } } } },
      },
      etcd: {
        init: {
          // Transforms each element using the function f.
          mapExtraArgs(f): { clustermesh+: { apiserver+: { etcd+: { init+: { extraArgs: std.map(f, super.extraArgs) } } } } },
          // Transforms each element using the function f.
          mapExtraEnv(f): { clustermesh+: { apiserver+: { etcd+: { init+: { extraEnv: std.map(f, super.extraEnv) } } } } },
          withExtraArgs(extraArgs): { clustermesh+: { apiserver+: { etcd+: { init+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraArgsMixin(extraArgs): { clustermesh+: { apiserver+: { etcd+: { init+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } } },
          withExtraEnv(extraEnv): { clustermesh+: { apiserver+: { etcd+: { init+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraEnvMixin(extraEnv): { clustermesh+: { apiserver+: { etcd+: { init+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } } },
          withResources(resources): { clustermesh+: { apiserver+: { etcd+: { init+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { clustermesh+: { apiserver+: { etcd+: { init+: { resources+: resources } } } } },
        },
        securityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { clustermesh+: { apiserver+: { etcd+: { securityContext+: { capabilities+: capabilities } } } } },
        },
        withInit(init): { clustermesh+: { apiserver+: { etcd+: { init: init } } } },
        // **Note:** This function merges passed data with existing values
        withInitMixin(init): { clustermesh+: { apiserver+: { etcd+: { init+: init } } } },
        withLifecycle(lifecycle): { clustermesh+: { apiserver+: { etcd+: { lifecycle: lifecycle } } } },
        // **Note:** This function merges passed data with existing values
        withLifecycleMixin(lifecycle): { clustermesh+: { apiserver+: { etcd+: { lifecycle+: lifecycle } } } },
        withResources(resources): { clustermesh+: { apiserver+: { etcd+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { clustermesh+: { apiserver+: { etcd+: { resources+: resources } } } },
        withSecurityContext(securityContext): { clustermesh+: { apiserver+: { etcd+: { securityContext: securityContext } } } },
        // **Note:** This function merges passed data with existing values
        withSecurityContextMixin(securityContext): { clustermesh+: { apiserver+: { etcd+: { securityContext+: securityContext } } } },
        // Allowed values: `"Disk"`, `"Memory"`
        withStorageMedium(storageMedium): { clustermesh+: { apiserver+: { etcd+: { storageMedium: storageMedium } } } },
      },
      image: {
        withDigest(digest): { clustermesh+: { apiserver+: { image+: { digest: digest } } } },
        withOverride(override): { clustermesh+: { apiserver+: { image+: { override: override } } } },
        withPullPolicy(pullPolicy): { clustermesh+: { apiserver+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { clustermesh+: { apiserver+: { image+: { repository: repository } } } },
        withTag(tag): { clustermesh+: { apiserver+: { image+: { tag: tag } } } },
        withUseDigest(useDigest): { clustermesh+: { apiserver+: { image+: { useDigest: useDigest } } } },
      },
      kvstoremesh: {
        // Transforms each element using the function f.
        mapExtraArgs(f): { clustermesh+: { apiserver+: { kvstoremesh+: { extraArgs: std.map(f, super.extraArgs) } } } },
        // Transforms each element using the function f.
        mapExtraEnv(f): { clustermesh+: { apiserver+: { kvstoremesh+: { extraEnv: std.map(f, super.extraEnv) } } } },
        // Transforms each element using the function f.
        mapExtraVolumeMounts(f): { clustermesh+: { apiserver+: { kvstoremesh+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } } },
        securityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: { capabilities+: capabilities } } } } },
        },
        withEnabled(enabled): { clustermesh+: { apiserver+: { kvstoremesh+: { enabled: enabled } } } },
        withEtcdQPS(etcdQPS): { clustermesh+: { apiserver+: { kvstoremesh+: { etcdQPS: etcdQPS } } } },
        withExtraArgs(extraArgs): { clustermesh+: { apiserver+: { kvstoremesh+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraArgsMixin(extraArgs): { clustermesh+: { apiserver+: { kvstoremesh+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } },
        withExtraEnv(extraEnv): { clustermesh+: { apiserver+: { kvstoremesh+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraEnvMixin(extraEnv): { clustermesh+: { apiserver+: { kvstoremesh+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        withExtraVolumeMounts(extraVolumeMounts): { clustermesh+: { apiserver+: { kvstoremesh+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumeMountsMixin(extraVolumeMounts): { clustermesh+: { apiserver+: { kvstoremesh+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        withHealthPort(healthPort): { clustermesh+: { apiserver+: { kvstoremesh+: { healthPort: healthPort } } } },
        withKvstoreMode(kvstoreMode): { clustermesh+: { apiserver+: { kvstoremesh+: { kvstoreMode: kvstoreMode } } } },
        withLifecycle(lifecycle): { clustermesh+: { apiserver+: { kvstoremesh+: { lifecycle: lifecycle } } } },
        // **Note:** This function merges passed data with existing values
        withLifecycleMixin(lifecycle): { clustermesh+: { apiserver+: { kvstoremesh+: { lifecycle+: lifecycle } } } },
        withReadinessProbe(readinessProbe): { clustermesh+: { apiserver+: { kvstoremesh+: { readinessProbe: readinessProbe } } } },
        // **Note:** This function merges passed data with existing values
        withReadinessProbeMixin(readinessProbe): { clustermesh+: { apiserver+: { kvstoremesh+: { readinessProbe+: readinessProbe } } } },
        withResources(resources): { clustermesh+: { apiserver+: { kvstoremesh+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { clustermesh+: { apiserver+: { kvstoremesh+: { resources+: resources } } } },
        withSecurityContext(securityContext): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext: securityContext } } } },
        // **Note:** This function merges passed data with existing values
        withSecurityContextMixin(securityContext): { clustermesh+: { apiserver+: { kvstoremesh+: { securityContext+: securityContext } } } },
      },
      // Transforms each element using the function f.
      mapExtraArgs(f): { clustermesh+: { apiserver+: { extraArgs: std.map(f, super.extraArgs) } } },
      // Transforms each element using the function f.
      mapExtraEnv(f): { clustermesh+: { apiserver+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { clustermesh+: { apiserver+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { clustermesh+: { apiserver+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { clustermesh+: { apiserver+: { tolerations: std.map(f, super.tolerations) } } },
      // Transforms each element using the function f.
      mapTopologySpreadConstraints(f): { clustermesh+: { apiserver+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } } },
      metrics: {
        etcd: {
          withEnabled(enabled): { clustermesh+: { apiserver+: { metrics+: { etcd+: { enabled: enabled } } } } },
          withMode(mode): { clustermesh+: { apiserver+: { metrics+: { etcd+: { mode: mode } } } } },
          withPort(port): { clustermesh+: { apiserver+: { metrics+: { etcd+: { port: port } } } } },
        },
        kvstoremesh: {
          withEnabled(enabled): { clustermesh+: { apiserver+: { metrics+: { kvstoremesh+: { enabled: enabled } } } } },
          withPort(port): { clustermesh+: { apiserver+: { metrics+: { kvstoremesh+: { port: port } } } } },
        },
        serviceMonitor: {
          etcd: {
            // Transforms each element using the function f.
            mapMetricRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } } } },
            // Transforms each element using the function f.
            mapRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { relabelings: std.map(f, super.relabelings) } } } } } },
            withInterval(interval): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { interval: interval } } } } } },
            withMetricRelabelings(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } } },
            // **Note:** This function appends passed data to existing values
            withMetricRelabelingsMixin(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } } },
            withRelabelings(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } } },
            // **Note:** This function appends passed data to existing values
            withRelabelingsMixin(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } } },
            withScrapeTimeout(scrapeTimeout): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: { scrapeTimeout: scrapeTimeout } } } } } },
          },
          kvstoremesh: {
            // Transforms each element using the function f.
            mapMetricRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } } } },
            // Transforms each element using the function f.
            mapRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { relabelings: std.map(f, super.relabelings) } } } } } },
            withInterval(interval): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { interval: interval } } } } } },
            withMetricRelabelings(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } } },
            // **Note:** This function appends passed data to existing values
            withMetricRelabelingsMixin(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } } },
            withRelabelings(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } } },
            // **Note:** This function appends passed data to existing values
            withRelabelingsMixin(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } } },
            withScrapeTimeout(scrapeTimeout): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: { scrapeTimeout: scrapeTimeout } } } } } },
          },
          // Transforms each element using the function f.
          mapMetricRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } } },
          // Transforms each element using the function f.
          mapRelabelings(f): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } } },
          withAnnotations(annotations): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { annotations: annotations } } } } },
          // **Note:** This function merges passed data with existing values
          withAnnotationsMixin(annotations): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } } },
          withEnabled(enabled): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { enabled: enabled } } } } },
          withEtcd(etcd): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd: etcd } } } } },
          // **Note:** This function merges passed data with existing values
          withEtcdMixin(etcd): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { etcd+: etcd } } } } },
          withInterval(interval): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { interval: interval } } } } },
          withKvstoremesh(kvstoremesh): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh: kvstoremesh } } } } },
          // **Note:** This function merges passed data with existing values
          withKvstoremeshMixin(kvstoremesh): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { kvstoremesh+: kvstoremesh } } } } },
          withLabels(labels): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { labels: labels } } } } },
          // **Note:** This function merges passed data with existing values
          withLabelsMixin(labels): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { labels+: labels } } } } },
          withMetricRelabelings(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } },
          // **Note:** This function appends passed data to existing values
          withMetricRelabelingsMixin(metricRelabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } },
          withRelabelings(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } },
          // **Note:** This function appends passed data to existing values
          withRelabelingsMixin(relabelings): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } },
          withScrapeTimeout(scrapeTimeout): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } } },
        },
        withEnabled(enabled): { clustermesh+: { apiserver+: { metrics+: { enabled: enabled } } } },
        withEtcd(etcd): { clustermesh+: { apiserver+: { metrics+: { etcd: etcd } } } },
        // **Note:** This function merges passed data with existing values
        withEtcdMixin(etcd): { clustermesh+: { apiserver+: { metrics+: { etcd+: etcd } } } },
        withKvstoremesh(kvstoremesh): { clustermesh+: { apiserver+: { metrics+: { kvstoremesh: kvstoremesh } } } },
        // **Note:** This function merges passed data with existing values
        withKvstoremeshMixin(kvstoremesh): { clustermesh+: { apiserver+: { metrics+: { kvstoremesh+: kvstoremesh } } } },
        withPort(port): { clustermesh+: { apiserver+: { metrics+: { port: port } } } },
        withServiceMonitor(serviceMonitor): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor: serviceMonitor } } } },
        // **Note:** This function merges passed data with existing values
        withServiceMonitorMixin(serviceMonitor): { clustermesh+: { apiserver+: { metrics+: { serviceMonitor+: serviceMonitor } } } },
      },
      nodeSelector: {
        withKubernetesIoOs(kubernetesIoOs): { clustermesh+: { apiserver+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } } },
      },
      podDisruptionBudget: {
        withEnabled(enabled): { clustermesh+: { apiserver+: { podDisruptionBudget+: { enabled: enabled } } } },
        withMaxUnavailable(maxUnavailable): { clustermesh+: { apiserver+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } } },
        withMinAvailable(minAvailable): { clustermesh+: { apiserver+: { podDisruptionBudget+: { minAvailable: minAvailable } } } },
        withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { clustermesh+: { apiserver+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } } },
      },
      podSecurityContext: {
        withFsGroup(fsGroup): { clustermesh+: { apiserver+: { podSecurityContext+: { fsGroup: fsGroup } } } },
        withRunAsGroup(runAsGroup): { clustermesh+: { apiserver+: { podSecurityContext+: { runAsGroup: runAsGroup } } } },
        withRunAsNonRoot(runAsNonRoot): { clustermesh+: { apiserver+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withRunAsUser(runAsUser): { clustermesh+: { apiserver+: { podSecurityContext+: { runAsUser: runAsUser } } } },
      },
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { clustermesh+: { apiserver+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { clustermesh+: { apiserver+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { clustermesh+: { apiserver+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { clustermesh+: { apiserver+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { clustermesh+: { apiserver+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { clustermesh+: { apiserver+: { securityContext+: { capabilities+: capabilities } } } },
      },
      service: {
        // Transforms each element using the function f.
        mapLoadBalancerSourceRanges(f): { clustermesh+: { apiserver+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } } },
        withAnnotations(annotations): { clustermesh+: { apiserver+: { service+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { clustermesh+: { apiserver+: { service+: { annotations+: annotations } } } },
        // Allowed values: `"HAOnly"`, `"Always"`, `"Never"`
        withEnableSessionAffinity(enableSessionAffinity): { clustermesh+: { apiserver+: { service+: { enableSessionAffinity: enableSessionAffinity } } } },
        // Allowed values: `"Local"`, `"Cluster"`
        withExternalTrafficPolicy(externalTrafficPolicy): { clustermesh+: { apiserver+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } } },
        withExternallyCreated(externallyCreated): { clustermesh+: { apiserver+: { service+: { externallyCreated: externallyCreated } } } },
        // Allowed values: `"Local"`, `"Cluster"`
        withInternalTrafficPolicy(internalTrafficPolicy): { clustermesh+: { apiserver+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } } },
        withLabels(labels): { clustermesh+: { apiserver+: { service+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { clustermesh+: { apiserver+: { service+: { labels+: labels } } } },
        withLoadBalancerClass(loadBalancerClass): { clustermesh+: { apiserver+: { service+: { loadBalancerClass: loadBalancerClass } } } },
        withLoadBalancerIP(loadBalancerIP): { clustermesh+: { apiserver+: { service+: { loadBalancerIP: loadBalancerIP } } } },
        withLoadBalancerSourceRanges(loadBalancerSourceRanges): { clustermesh+: { apiserver+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        // **Note:** This function appends passed data to existing values
        withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { clustermesh+: { apiserver+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        withNodePort(nodePort): { clustermesh+: { apiserver+: { service+: { nodePort: nodePort } } } },
        withType(type): { clustermesh+: { apiserver+: { service+: { type: type } } } },
      },
      tls: {
        auto: {
          server: {
            // Transforms each element using the function f.
            mapExtraDnsNames(f): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraDnsNames: std.map(f, super.extraDnsNames) } } } } } },
            // Transforms each element using the function f.
            mapExtraIpAddresses(f): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraIpAddresses: std.map(f, super.extraIpAddresses) } } } } } },
            withExtraDnsNames(extraDnsNames): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraDnsNames: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } } },
            // **Note:** This function appends passed data to existing values
            withExtraDnsNamesMixin(extraDnsNames): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraDnsNames+: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } } },
            withExtraIpAddresses(extraIpAddresses): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraIpAddresses: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } } },
            // **Note:** This function appends passed data to existing values
            withExtraIpAddressesMixin(extraIpAddresses): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: { extraIpAddresses+: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } } },
          },
          withCertManagerIssuerRef(certManagerIssuerRef): { clustermesh+: { apiserver+: { tls+: { auto+: { certManagerIssuerRef: certManagerIssuerRef } } } } },
          // **Note:** This function merges passed data with existing values
          withCertManagerIssuerRefMixin(certManagerIssuerRef): { clustermesh+: { apiserver+: { tls+: { auto+: { certManagerIssuerRef+: certManagerIssuerRef } } } } },
          withCertValidityDuration(certValidityDuration): { clustermesh+: { apiserver+: { tls+: { auto+: { certValidityDuration: certValidityDuration } } } } },
          withEnabled(enabled): { clustermesh+: { apiserver+: { tls+: { auto+: { enabled: enabled } } } } },
          withMethod(method): { clustermesh+: { apiserver+: { tls+: { auto+: { method: method } } } } },
          withPrivateKey(privateKey): { clustermesh+: { apiserver+: { tls+: { auto+: { privateKey: privateKey } } } } },
          // **Note:** This function merges passed data with existing values
          withPrivateKeyMixin(privateKey): { clustermesh+: { apiserver+: { tls+: { auto+: { privateKey+: privateKey } } } } },
          withSchedule(schedule): { clustermesh+: { apiserver+: { tls+: { auto+: { schedule: schedule } } } } },
          withServer(server): { clustermesh+: { apiserver+: { tls+: { auto+: { server: server } } } } },
          // **Note:** This function merges passed data with existing values
          withServerMixin(server): { clustermesh+: { apiserver+: { tls+: { auto+: { server+: server } } } } },
          withSubject(subject): { clustermesh+: { apiserver+: { tls+: { auto+: { subject: subject } } } } },
          // **Note:** This function merges passed data with existing values
          withSubjectMixin(subject): { clustermesh+: { apiserver+: { tls+: { auto+: { subject+: subject } } } } },
        },
        withAuthMode(authMode): { clustermesh+: { apiserver+: { tls+: { authMode: authMode } } } },
        withAuto(auto): { clustermesh+: { apiserver+: { tls+: { auto: auto } } } },
        // **Note:** This function merges passed data with existing values
        withAutoMixin(auto): { clustermesh+: { apiserver+: { tls+: { auto+: auto } } } },
      },
      updateStrategy: {
        rollingUpdate: {
          withMaxSurge(maxSurge): { clustermesh+: { apiserver+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } } },
          withMaxUnavailable(maxUnavailable): { clustermesh+: { apiserver+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } } },
        },
        withRollingUpdate(rollingUpdate): { clustermesh+: { apiserver+: { updateStrategy+: { rollingUpdate: rollingUpdate } } } },
        // **Note:** This function merges passed data with existing values
        withRollingUpdateMixin(rollingUpdate): { clustermesh+: { apiserver+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } } },
        withType(type): { clustermesh+: { apiserver+: { updateStrategy+: { type: type } } } },
      },
      withAffinity(affinity): { clustermesh+: { apiserver+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { clustermesh+: { apiserver+: { affinity+: affinity } } },
      withEtcd(etcd): { clustermesh+: { apiserver+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { clustermesh+: { apiserver+: { etcd+: etcd } } },
      withEtcdQPS(etcdQPS): { clustermesh+: { apiserver+: { etcdQPS: etcdQPS } } },
      withExtraArgs(extraArgs): { clustermesh+: { apiserver+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      // **Note:** This function appends passed data to existing values
      withExtraArgsMixin(extraArgs): { clustermesh+: { apiserver+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } },
      withExtraEnv(extraEnv): { clustermesh+: { apiserver+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { clustermesh+: { apiserver+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      withExtraVolumeMounts(extraVolumeMounts): { clustermesh+: { apiserver+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { clustermesh+: { apiserver+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      withExtraVolumes(extraVolumes): { clustermesh+: { apiserver+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { clustermesh+: { apiserver+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withHealthPort(healthPort): { clustermesh+: { apiserver+: { healthPort: healthPort } } },
      withImage(image): { clustermesh+: { apiserver+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { clustermesh+: { apiserver+: { image+: image } } },
      withKvstoremesh(kvstoremesh): { clustermesh+: { apiserver+: { kvstoremesh: kvstoremesh } } },
      // **Note:** This function merges passed data with existing values
      withKvstoremeshMixin(kvstoremesh): { clustermesh+: { apiserver+: { kvstoremesh+: kvstoremesh } } },
      withLifecycle(lifecycle): { clustermesh+: { apiserver+: { lifecycle: lifecycle } } },
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { clustermesh+: { apiserver+: { lifecycle+: lifecycle } } },
      withMetrics(metrics): { clustermesh+: { apiserver+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { clustermesh+: { apiserver+: { metrics+: metrics } } },
      withNodeSelector(nodeSelector): { clustermesh+: { apiserver+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { clustermesh+: { apiserver+: { nodeSelector+: nodeSelector } } },
      withPodAnnotations(podAnnotations): { clustermesh+: { apiserver+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { clustermesh+: { apiserver+: { podAnnotations+: podAnnotations } } },
      withPodDisruptionBudget(podDisruptionBudget): { clustermesh+: { apiserver+: { podDisruptionBudget: podDisruptionBudget } } },
      // **Note:** This function merges passed data with existing values
      withPodDisruptionBudgetMixin(podDisruptionBudget): { clustermesh+: { apiserver+: { podDisruptionBudget+: podDisruptionBudget } } },
      withPodLabels(podLabels): { clustermesh+: { apiserver+: { podLabels: podLabels } } },
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { clustermesh+: { apiserver+: { podLabels+: podLabels } } },
      withPodSecurityContext(podSecurityContext): { clustermesh+: { apiserver+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { clustermesh+: { apiserver+: { podSecurityContext+: podSecurityContext } } },
      withPriorityClassName(priorityClassName): { clustermesh+: { apiserver+: { priorityClassName: priorityClassName } } },
      withReadinessProbe(readinessProbe): { clustermesh+: { apiserver+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { clustermesh+: { apiserver+: { readinessProbe+: readinessProbe } } },
      withReplicas(replicas): { clustermesh+: { apiserver+: { replicas: replicas } } },
      withResources(resources): { clustermesh+: { apiserver+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { clustermesh+: { apiserver+: { resources+: resources } } },
      withSecurityContext(securityContext): { clustermesh+: { apiserver+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { clustermesh+: { apiserver+: { securityContext+: securityContext } } },
      withService(service): { clustermesh+: { apiserver+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { clustermesh+: { apiserver+: { service+: service } } },
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { clustermesh+: { apiserver+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      withTls(tls): { clustermesh+: { apiserver+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { clustermesh+: { apiserver+: { tls+: tls } } },
      withTolerations(tolerations): { clustermesh+: { apiserver+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { clustermesh+: { apiserver+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      withTopologySpreadConstraints(topologySpreadConstraints): { clustermesh+: { apiserver+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      // **Note:** This function appends passed data to existing values
      withTopologySpreadConstraintsMixin(topologySpreadConstraints): { clustermesh+: { apiserver+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      withUpdateStrategy(updateStrategy): { clustermesh+: { apiserver+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { clustermesh+: { apiserver+: { updateStrategy+: updateStrategy } } },
    },
    config: {
      withClusters(clusters): { clustermesh+: { config+: { clusters: clusters } } },
      // **Note:** This function merges passed data with existing values
      withClustersMixin(clusters): { clustermesh+: { config+: { clusters+: clusters } } },
      withDomain(domain): { clustermesh+: { config+: { domain: domain } } },
      withEnabled(enabled): { clustermesh+: { config+: { enabled: enabled } } },
    },
    mcsapi: {
      corednsAutoConfigure: {
        coredns: {
          withClusterDomain(clusterDomain): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { clusterDomain: clusterDomain } } } } },
          withClustersetDomain(clustersetDomain): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { clustersetDomain: clustersetDomain } } } } },
          withConfigMapName(configMapName): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { configMapName: configMapName } } } } },
          withDeploymentName(deploymentName): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { deploymentName: deploymentName } } } } },
          withNamespace(namespace): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { namespace: namespace } } } } },
          withServiceAccountName(serviceAccountName): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: { serviceAccountName: serviceAccountName } } } } },
        },
        // Transforms each element using the function f.
        mapExtraArgs(f): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraArgs: std.map(f, super.extraArgs) } } } },
        // Transforms each element using the function f.
        mapExtraVolumeMounts(f): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } } },
        // Transforms each element using the function f.
        mapExtraVolumes(f): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumes: std.map(f, super.extraVolumes) } } } },
        // Transforms each element using the function f.
        mapTolerations(f): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { tolerations: std.map(f, super.tolerations) } } } },
        withAffinity(affinity): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { affinity: affinity } } } },
        // **Note:** This function merges passed data with existing values
        withAffinityMixin(affinity): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { affinity+: affinity } } } },
        withAnnotations(annotations): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { annotations+: annotations } } } },
        withCoredns(coredns): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns: coredns } } } },
        // **Note:** This function merges passed data with existing values
        withCorednsMixin(coredns): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { coredns+: coredns } } } },
        withEnabled(enabled): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraArgsMixin(extraArgs): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } } } },
        withExtraVolumeMounts(extraVolumeMounts): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumeMountsMixin(extraVolumeMounts): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        withExtraVolumes(extraVolumes): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumesMixin(extraVolumes): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        withNodeSelector(nodeSelector): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { nodeSelector: nodeSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNodeSelectorMixin(nodeSelector): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { nodeSelector+: nodeSelector } } } },
        withPodLabels(podLabels): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { podLabels: podLabels } } } },
        // **Note:** This function merges passed data with existing values
        withPodLabelsMixin(podLabels): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { podLabels+: podLabels } } } },
        withPriorityClassName(priorityClassName): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { priorityClassName: priorityClassName } } } },
        withResources(resources): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { resources+: resources } } } },
        withTolerations(tolerations): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } },
        // **Note:** This function appends passed data to existing values
        withTolerationsMixin(tolerations): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } } },
        withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } } },
      },
      withCorednsAutoConfigure(corednsAutoConfigure): { clustermesh+: { mcsapi+: { corednsAutoConfigure: corednsAutoConfigure } } },
      // **Note:** This function merges passed data with existing values
      withCorednsAutoConfigureMixin(corednsAutoConfigure): { clustermesh+: { mcsapi+: { corednsAutoConfigure+: corednsAutoConfigure } } },
      withEnabled(enabled): { clustermesh+: { mcsapi+: { enabled: enabled } } },
      withInstallCRDs(installCRDs): { clustermesh+: { mcsapi+: { installCRDs: installCRDs } } },
    },
    withAnnotations(annotations): { clustermesh+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { clustermesh+: { annotations+: annotations } },
    withApiserver(apiserver): { clustermesh+: { apiserver: apiserver } },
    // **Note:** This function merges passed data with existing values
    withApiserverMixin(apiserver): { clustermesh+: { apiserver+: apiserver } },
    withCacheTTL(cacheTTL): { clustermesh+: { cacheTTL: cacheTTL } },
    withConfig(config): { clustermesh+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { clustermesh+: { config+: config } },
    withDefaultGlobalNamespace(defaultGlobalNamespace): { clustermesh+: { defaultGlobalNamespace: defaultGlobalNamespace } },
    withEnableEndpointSliceSynchronization(enableEndpointSliceSynchronization): { clustermesh+: { enableEndpointSliceSynchronization: enableEndpointSliceSynchronization } },
    withMaxConnectedClusters(maxConnectedClusters): { clustermesh+: { maxConnectedClusters: maxConnectedClusters } },
    withMcsapi(mcsapi): { clustermesh+: { mcsapi: mcsapi } },
    // **Note:** This function merges passed data with existing values
    withMcsapiMixin(mcsapi): { clustermesh+: { mcsapi+: mcsapi } },
    withPolicyDefaultLocalCluster(policyDefaultLocalCluster): { clustermesh+: { policyDefaultLocalCluster: policyDefaultLocalCluster } },
    withUseAPIServer(useAPIServer): { clustermesh+: { useAPIServer: useAPIServer } },
  },
  cni: {
    resources: {
      limits: {
        withCpu(cpu): { cni+: { resources+: { limits+: { cpu: cpu } } } },
        withMemory(memory): { cni+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        withCpu(cpu): { cni+: { resources+: { requests+: { cpu: cpu } } } },
        withMemory(memory): { cni+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { cni+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { cni+: { resources+: { limits+: limits } } },
      withRequests(requests): { cni+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { cni+: { resources+: { requests+: requests } } },
    },
    withBinPath(binPath): { cni+: { binPath: binPath } },
    withChainingMode(chainingMode): { cni+: { chainingMode: chainingMode } },
    withChainingTarget(chainingTarget): { cni+: { chainingTarget: chainingTarget } },
    withConfFileMountPath(confFileMountPath): { cni+: { confFileMountPath: confFileMountPath } },
    withConfPath(confPath): { cni+: { confPath: confPath } },
    withConfigMap(configMap): { cni+: { configMap: configMap } },
    withConfigMapKey(configMapKey): { cni+: { configMapKey: configMapKey } },
    withCustomConf(customConf): { cni+: { customConf: customConf } },
    withEnableRouteMTUForCNIChaining(enableRouteMTUForCNIChaining): { cni+: { enableRouteMTUForCNIChaining: enableRouteMTUForCNIChaining } },
    withExclusive(exclusive): { cni+: { exclusive: exclusive } },
    withHostConfDirMountPath(hostConfDirMountPath): { cni+: { hostConfDirMountPath: hostConfDirMountPath } },
    withInstall(install): { cni+: { install: install } },
    withIptablesRemoveAWSRules(iptablesRemoveAWSRules): { cni+: { iptablesRemoveAWSRules: iptablesRemoveAWSRules } },
    withLogFile(logFile): { cni+: { logFile: logFile } },
    withResources(resources): { cni+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { cni+: { resources+: resources } },
    withUninstall(uninstall): { cni+: { uninstall: uninstall } },
  },
  configDriftDetection: {
    // Transforms each element using the function f.
    mapIgnoredKeys(f): { configDriftDetection+: { ignoredKeys: std.map(f, super.ignoredKeys) } },
    withDriftChecker(driftChecker): { configDriftDetection+: { driftChecker: driftChecker } },
    withEnabled(enabled): { configDriftDetection+: { enabled: enabled } },
    withIgnoredKeys(ignoredKeys): { configDriftDetection+: { ignoredKeys: if std.isArray(v=ignoredKeys) then ignoredKeys else [ignoredKeys] } },
    // **Note:** This function appends passed data to existing values
    withIgnoredKeysMixin(ignoredKeys): { configDriftDetection+: { ignoredKeys+: if std.isArray(v=ignoredKeys) then ignoredKeys else [ignoredKeys] } },
  },
  daemon: {
    withAllowedConfigOverrides(allowedConfigOverrides): { daemon+: { allowedConfigOverrides: allowedConfigOverrides } },
    withBlockedConfigOverrides(blockedConfigOverrides): { daemon+: { blockedConfigOverrides: blockedConfigOverrides } },
    withConfigSources(configSources): { daemon+: { configSources: configSources } },
    withEnableSourceIPVerification(enableSourceIPVerification): { daemon+: { enableSourceIPVerification: enableSourceIPVerification } },
    withRunPath(runPath): { daemon+: { runPath: runPath } },
  },
  dashboards: {
    withAnnotations(annotations): { dashboards+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { dashboards+: { annotations+: annotations } },
    withEnabled(enabled): { dashboards+: { enabled: enabled } },
    withLabel(label): { dashboards+: { label: label } },
    withLabelValue(labelValue): { dashboards+: { labelValue: labelValue } },
    withNamespace(namespace): { dashboards+: { namespace: namespace } },
  },
  datapathPlugins: {
    withEnabled(enabled): { datapathPlugins+: { enabled: enabled } },
    withStateDir(stateDir): { datapathPlugins+: { stateDir: stateDir } },
  },
  debug: {
    withEnabled(enabled): { debug+: { enabled: enabled } },
    withMetricsSamplingInterval(metricsSamplingInterval): { debug+: { metricsSamplingInterval: metricsSamplingInterval } },
    withVerbose(verbose): { debug+: { verbose: verbose } },
  },
  dnsProxy: {
    withDnsRejectResponseCode(dnsRejectResponseCode): { dnsProxy+: { dnsRejectResponseCode: dnsRejectResponseCode } },
    withEnableDnsCompression(enableDnsCompression): { dnsProxy+: { enableDnsCompression: enableDnsCompression } },
    withEndpointMaxIpPerHostname(endpointMaxIpPerHostname): { dnsProxy+: { endpointMaxIpPerHostname: endpointMaxIpPerHostname } },
    withIdleConnectionGracePeriod(idleConnectionGracePeriod): { dnsProxy+: { idleConnectionGracePeriod: idleConnectionGracePeriod } },
    withMaxDeferredConnectionDeletes(maxDeferredConnectionDeletes): { dnsProxy+: { maxDeferredConnectionDeletes: maxDeferredConnectionDeletes } },
    withMinTtl(minTtl): { dnsProxy+: { minTtl: minTtl } },
    withPreAllocateIdentities(preAllocateIdentities): { dnsProxy+: { preAllocateIdentities: preAllocateIdentities } },
    withPreCache(preCache): { dnsProxy+: { preCache: preCache } },
    withProxyPort(proxyPort): { dnsProxy+: { proxyPort: proxyPort } },
    withProxyResponseMaxDelay(proxyResponseMaxDelay): { dnsProxy+: { proxyResponseMaxDelay: proxyResponseMaxDelay } },
    withSocketLingerTimeout(socketLingerTimeout): { dnsProxy+: { socketLingerTimeout: socketLingerTimeout } },
  },
  egressGateway: {
    withEnabled(enabled): { egressGateway+: { enabled: enabled } },
    withReconciliationTriggerInterval(reconciliationTriggerInterval): { egressGateway+: { reconciliationTriggerInterval: reconciliationTriggerInterval } },
  },
  encryption: {
    ipsec: {
      withInterface(interface): { encryption+: { ipsec+: { interface: interface } } },
      withKeyFile(keyFile): { encryption+: { ipsec+: { keyFile: keyFile } } },
      withKeyRotationDuration(keyRotationDuration): { encryption+: { ipsec+: { keyRotationDuration: keyRotationDuration } } },
      withKeyWatcher(keyWatcher): { encryption+: { ipsec+: { keyWatcher: keyWatcher } } },
      withMountPath(mountPath): { encryption+: { ipsec+: { mountPath: mountPath } } },
      withSecretName(secretName): { encryption+: { ipsec+: { secretName: secretName } } },
    },
    strictMode: {
      egress: {
        withAllowRemoteNodeIdentities(allowRemoteNodeIdentities): { encryption+: { strictMode+: { egress+: { allowRemoteNodeIdentities: allowRemoteNodeIdentities } } } },
        withCidr(cidr): { encryption+: { strictMode+: { egress+: { cidr: cidr } } } },
        withEnabled(enabled): { encryption+: { strictMode+: { egress+: { enabled: enabled } } } },
      },
      ingress: {
        withEnabled(enabled): { encryption+: { strictMode+: { ingress+: { enabled: enabled } } } },
      },
      withEgress(egress): { encryption+: { strictMode+: { egress: egress } } },
      // **Note:** This function merges passed data with existing values
      withEgressMixin(egress): { encryption+: { strictMode+: { egress+: egress } } },
      withIngress(ingress): { encryption+: { strictMode+: { ingress: ingress } } },
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { encryption+: { strictMode+: { ingress+: ingress } } },
    },
    wireguard: {
      withPersistentKeepalive(persistentKeepalive): { encryption+: { wireguard+: { persistentKeepalive: persistentKeepalive } } },
    },
    withEnabled(enabled): { encryption+: { enabled: enabled } },
    withIpsec(ipsec): { encryption+: { ipsec: ipsec } },
    // **Note:** This function merges passed data with existing values
    withIpsecMixin(ipsec): { encryption+: { ipsec+: ipsec } },
    withNodeEncryption(nodeEncryption): { encryption+: { nodeEncryption: nodeEncryption } },
    withStrictMode(strictMode): { encryption+: { strictMode: strictMode } },
    // **Note:** This function merges passed data with existing values
    withStrictModeMixin(strictMode): { encryption+: { strictMode+: strictMode } },
    withType(type): { encryption+: { type: type } },
    withWireguard(wireguard): { encryption+: { wireguard: wireguard } },
    // **Note:** This function merges passed data with existing values
    withWireguardMixin(wireguard): { encryption+: { wireguard+: wireguard } },
    withZtunnel(ztunnel): { encryption+: { ztunnel: ztunnel } },
    // **Note:** This function merges passed data with existing values
    withZtunnelMixin(ztunnel): { encryption+: { ztunnel+: ztunnel } },
    ztunnel: {
      ca: {
        // Allowed values: `"spire"`, `"internal"`
        withType(type): { encryption+: { ztunnel+: { ca+: { type: type } } } },
      },
      image: {
        withDigest(digest): { encryption+: { ztunnel+: { image+: { digest: digest } } } },
        withOverride(override): { encryption+: { ztunnel+: { image+: { override: override } } } },
        withPullPolicy(pullPolicy): { encryption+: { ztunnel+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { encryption+: { ztunnel+: { image+: { repository: repository } } } },
        withTag(tag): { encryption+: { ztunnel+: { image+: { tag: tag } } } },
        withUseDigest(useDigest): { encryption+: { ztunnel+: { image+: { useDigest: useDigest } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnv(f): { encryption+: { ztunnel+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { encryption+: { ztunnel+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { encryption+: { ztunnel+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { encryption+: { ztunnel+: { tolerations: std.map(f, super.tolerations) } } },
      nodeSelector: {
        withKubernetesIoOs(kubernetesIoOs): { encryption+: { ztunnel+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } } },
      },
      readinessProbe: {
        withFailureThreshold(failureThreshold): { encryption+: { ztunnel+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        withInitialDelaySeconds(initialDelaySeconds): { encryption+: { ztunnel+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        withPeriodSeconds(periodSeconds): { encryption+: { ztunnel+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
      },
      resources: {
        requests: {
          withCpu(cpu): { encryption+: { ztunnel+: { resources+: { requests+: { cpu: cpu } } } } },
          withMemory(memory): { encryption+: { ztunnel+: { resources+: { requests+: { memory: memory } } } } },
        },
        withRequests(requests): { encryption+: { ztunnel+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { encryption+: { ztunnel+: { resources+: { requests+: requests } } } },
      },
      secrets: {
        withBootstrapRootCert(bootstrapRootCert): { encryption+: { ztunnel+: { secrets+: { bootstrapRootCert: bootstrapRootCert } } } },
      },
      // Helpers to construct a single item of `tolerations`.
      tolerations: {
        withEffect(effect): { effect: effect },
        withKey(key): { key: key },
        withOperator(operator): { operator: operator },
      },
      updateStrategy: {
        rollingUpdate: {
          withMaxSurge(maxSurge): { encryption+: { ztunnel+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } } },
          withMaxUnavailable(maxUnavailable): { encryption+: { ztunnel+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } } },
        },
        withRollingUpdate(rollingUpdate): { encryption+: { ztunnel+: { updateStrategy+: { rollingUpdate: rollingUpdate } } } },
        // **Note:** This function merges passed data with existing values
        withRollingUpdateMixin(rollingUpdate): { encryption+: { ztunnel+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } } },
        withType(type): { encryption+: { ztunnel+: { updateStrategy+: { type: type } } } },
      },
      withAffinity(affinity): { encryption+: { ztunnel+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { encryption+: { ztunnel+: { affinity+: affinity } } },
      withAnnotations(annotations): { encryption+: { ztunnel+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { encryption+: { ztunnel+: { annotations+: annotations } } },
      withCa(ca): { encryption+: { ztunnel+: { ca: ca } } },
      withCaAddress(caAddress): { encryption+: { ztunnel+: { caAddress: caAddress } } },
      // **Note:** This function merges passed data with existing values
      withCaMixin(ca): { encryption+: { ztunnel+: { ca+: ca } } },
      withExtraEnv(extraEnv): { encryption+: { ztunnel+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { encryption+: { ztunnel+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      withExtraVolumeMounts(extraVolumeMounts): { encryption+: { ztunnel+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { encryption+: { ztunnel+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      withExtraVolumes(extraVolumes): { encryption+: { ztunnel+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { encryption+: { ztunnel+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withHealthPort(healthPort): { encryption+: { ztunnel+: { healthPort: healthPort } } },
      withImage(image): { encryption+: { ztunnel+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { encryption+: { ztunnel+: { image+: image } } },
      withMinReadySeconds(minReadySeconds): { encryption+: { ztunnel+: { minReadySeconds: minReadySeconds } } },
      withNodeSelector(nodeSelector): { encryption+: { ztunnel+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { encryption+: { ztunnel+: { nodeSelector+: nodeSelector } } },
      withPodAnnotations(podAnnotations): { encryption+: { ztunnel+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { encryption+: { ztunnel+: { podAnnotations+: podAnnotations } } },
      withPodLabels(podLabels): { encryption+: { ztunnel+: { podLabels: podLabels } } },
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { encryption+: { ztunnel+: { podLabels+: podLabels } } },
      withPriorityClassName(priorityClassName): { encryption+: { ztunnel+: { priorityClassName: priorityClassName } } },
      withReadinessProbe(readinessProbe): { encryption+: { ztunnel+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { encryption+: { ztunnel+: { readinessProbe+: readinessProbe } } },
      withResources(resources): { encryption+: { ztunnel+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { encryption+: { ztunnel+: { resources+: resources } } },
      withSecrets(secrets): { encryption+: { ztunnel+: { secrets: secrets } } },
      // **Note:** This function merges passed data with existing values
      withSecretsMixin(secrets): { encryption+: { ztunnel+: { secrets+: secrets } } },
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { encryption+: { ztunnel+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      withTolerations(tolerations): { encryption+: { ztunnel+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { encryption+: { ztunnel+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      withUpdateStrategy(updateStrategy): { encryption+: { ztunnel+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { encryption+: { ztunnel+: { updateStrategy+: updateStrategy } } },
    },
  },
  endpointHealthChecking: {
    withEnabled(enabled): { endpointHealthChecking+: { enabled: enabled } },
  },
  endpointRoutes: {
    withEnabled(enabled): { endpointRoutes+: { enabled: enabled } },
  },
  eni: {
    // Transforms each element using the function f.
    mapInstanceTagsFilter(f): { eni+: { instanceTagsFilter: std.map(f, super.instanceTagsFilter) } },
    // Transforms each element using the function f.
    mapSubnetIDsFilter(f): { eni+: { subnetIDsFilter: std.map(f, super.subnetIDsFilter) } },
    // Transforms each element using the function f.
    mapSubnetTagsFilter(f): { eni+: { subnetTagsFilter: std.map(f, super.subnetTagsFilter) } },
    nodeSpec: {
      // Transforms each element using the function f.
      mapExcludeInterfaceTags(f): { eni+: { nodeSpec+: { excludeInterfaceTags: std.map(f, super.excludeInterfaceTags) } } },
      // Transforms each element using the function f.
      mapSecurityGroupTags(f): { eni+: { nodeSpec+: { securityGroupTags: std.map(f, super.securityGroupTags) } } },
      // Transforms each element using the function f.
      mapSecurityGroups(f): { eni+: { nodeSpec+: { securityGroups: std.map(f, super.securityGroups) } } },
      // Transforms each element using the function f.
      mapSubnetIDs(f): { eni+: { nodeSpec+: { subnetIDs: std.map(f, super.subnetIDs) } } },
      // Transforms each element using the function f.
      mapSubnetTags(f): { eni+: { nodeSpec+: { subnetTags: std.map(f, super.subnetTags) } } },
      withDeleteOnTermination(deleteOnTermination): { eni+: { nodeSpec+: { deleteOnTermination: deleteOnTermination } } },
      withDisablePrefixDelegation(disablePrefixDelegation): { eni+: { nodeSpec+: { disablePrefixDelegation: disablePrefixDelegation } } },
      withExcludeInterfaceTags(excludeInterfaceTags): { eni+: { nodeSpec+: { excludeInterfaceTags: if std.isArray(v=excludeInterfaceTags) then excludeInterfaceTags else [excludeInterfaceTags] } } },
      // **Note:** This function appends passed data to existing values
      withExcludeInterfaceTagsMixin(excludeInterfaceTags): { eni+: { nodeSpec+: { excludeInterfaceTags+: if std.isArray(v=excludeInterfaceTags) then excludeInterfaceTags else [excludeInterfaceTags] } } },
      withFirstInterfaceIndex(firstInterfaceIndex): { eni+: { nodeSpec+: { firstInterfaceIndex: firstInterfaceIndex } } },
      withSecurityGroupTags(securityGroupTags): { eni+: { nodeSpec+: { securityGroupTags: if std.isArray(v=securityGroupTags) then securityGroupTags else [securityGroupTags] } } },
      // **Note:** This function appends passed data to existing values
      withSecurityGroupTagsMixin(securityGroupTags): { eni+: { nodeSpec+: { securityGroupTags+: if std.isArray(v=securityGroupTags) then securityGroupTags else [securityGroupTags] } } },
      withSecurityGroups(securityGroups): { eni+: { nodeSpec+: { securityGroups: if std.isArray(v=securityGroups) then securityGroups else [securityGroups] } } },
      // **Note:** This function appends passed data to existing values
      withSecurityGroupsMixin(securityGroups): { eni+: { nodeSpec+: { securityGroups+: if std.isArray(v=securityGroups) then securityGroups else [securityGroups] } } },
      withSubnetIDs(subnetIDs): { eni+: { nodeSpec+: { subnetIDs: if std.isArray(v=subnetIDs) then subnetIDs else [subnetIDs] } } },
      // **Note:** This function appends passed data to existing values
      withSubnetIDsMixin(subnetIDs): { eni+: { nodeSpec+: { subnetIDs+: if std.isArray(v=subnetIDs) then subnetIDs else [subnetIDs] } } },
      withSubnetTags(subnetTags): { eni+: { nodeSpec+: { subnetTags: if std.isArray(v=subnetTags) then subnetTags else [subnetTags] } } },
      // **Note:** This function appends passed data to existing values
      withSubnetTagsMixin(subnetTags): { eni+: { nodeSpec+: { subnetTags+: if std.isArray(v=subnetTags) then subnetTags else [subnetTags] } } },
      withUsePrimaryAddress(usePrimaryAddress): { eni+: { nodeSpec+: { usePrimaryAddress: usePrimaryAddress } } },
    },
    withAwsEnablePrefixDelegation(awsEnablePrefixDelegation): { eni+: { awsEnablePrefixDelegation: awsEnablePrefixDelegation } },
    withAwsReleaseExcessIPs(awsReleaseExcessIPs): { eni+: { awsReleaseExcessIPs: awsReleaseExcessIPs } },
    withEc2APIEndpoint(ec2APIEndpoint): { eni+: { ec2APIEndpoint: ec2APIEndpoint } },
    withEnabled(enabled): { eni+: { enabled: enabled } },
    withEniTags(eniTags): { eni+: { eniTags: eniTags } },
    // **Note:** This function merges passed data with existing values
    withEniTagsMixin(eniTags): { eni+: { eniTags+: eniTags } },
    withGcInterval(gcInterval): { eni+: { gcInterval: gcInterval } },
    withGcTags(gcTags): { eni+: { gcTags: gcTags } },
    // **Note:** This function merges passed data with existing values
    withGcTagsMixin(gcTags): { eni+: { gcTags+: gcTags } },
    withIamRole(iamRole): { eni+: { iamRole: iamRole } },
    withInstanceTagsFilter(instanceTagsFilter): { eni+: { instanceTagsFilter: if std.isArray(v=instanceTagsFilter) then instanceTagsFilter else [instanceTagsFilter] } },
    // **Note:** This function appends passed data to existing values
    withInstanceTagsFilterMixin(instanceTagsFilter): { eni+: { instanceTagsFilter+: if std.isArray(v=instanceTagsFilter) then instanceTagsFilter else [instanceTagsFilter] } },
    withNodeSpec(nodeSpec): { eni+: { nodeSpec: nodeSpec } },
    // **Note:** This function merges passed data with existing values
    withNodeSpecMixin(nodeSpec): { eni+: { nodeSpec+: nodeSpec } },
    withSubnetIDsFilter(subnetIDsFilter): { eni+: { subnetIDsFilter: if std.isArray(v=subnetIDsFilter) then subnetIDsFilter else [subnetIDsFilter] } },
    // **Note:** This function appends passed data to existing values
    withSubnetIDsFilterMixin(subnetIDsFilter): { eni+: { subnetIDsFilter+: if std.isArray(v=subnetIDsFilter) then subnetIDsFilter else [subnetIDsFilter] } },
    withSubnetTagsFilter(subnetTagsFilter): { eni+: { subnetTagsFilter: if std.isArray(v=subnetTagsFilter) then subnetTagsFilter else [subnetTagsFilter] } },
    // **Note:** This function appends passed data to existing values
    withSubnetTagsFilterMixin(subnetTagsFilter): { eni+: { subnetTagsFilter+: if std.isArray(v=subnetTagsFilter) then subnetTagsFilter else [subnetTagsFilter] } },
  },
  envoy: {
    affinity: {
      nodeAffinity: {
        requiredDuringSchedulingIgnoredDuringExecution: {
          // Transforms each element using the function f.
          mapNodeSelectorTerms(f): { envoy+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms: std.map(f, super.nodeSelectorTerms) } } } } },
          // Helpers to construct a single item of `nodeSelectorTerms`.
          nodeSelectorTerms: {
            // Transforms each element using the function f.
            mapMatchExpressions(f): { matchExpressions: std.map(f, super.matchExpressions) },
            // Helpers to construct a single item of `matchExpressions`.
            matchExpressions: {
              // Transforms each element using the function f.
              mapValues(f): { values: std.map(f, super.values) },
              withKey(key): { key: key },
              withOperator(operator): { operator: operator },
              withValues(values): { values: if std.isArray(v=values) then values else [values] },
              // **Note:** This function appends passed data to existing values
              withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
            },
            withMatchExpressions(matchExpressions): { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] },
            // **Note:** This function appends passed data to existing values
            withMatchExpressionsMixin(matchExpressions): { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] },
          },
          withNodeSelectorTerms(nodeSelectorTerms): { envoy+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms: if std.isArray(v=nodeSelectorTerms) then nodeSelectorTerms else [nodeSelectorTerms] } } } } },
          // **Note:** This function appends passed data to existing values
          withNodeSelectorTermsMixin(nodeSelectorTerms): { envoy+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: { nodeSelectorTerms+: if std.isArray(v=nodeSelectorTerms) then nodeSelectorTerms else [nodeSelectorTerms] } } } } },
        },
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: requiredDuringSchedulingIgnoredDuringExecution } } } },
        // **Note:** This function merges passed data with existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { nodeAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: requiredDuringSchedulingIgnoredDuringExecution } } } },
      },
      podAffinity: {
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { envoy+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        requiredDuringSchedulingIgnoredDuringExecution: {
          labelSelector: {
            matchLabels: {
              withK8sApp(k8sApp): { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } },
            },
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      podAntiAffinity: {
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { envoy+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        requiredDuringSchedulingIgnoredDuringExecution: {
          labelSelector: {
            matchLabels: {
              withK8sApp(k8sApp): { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } },
            },
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { envoy+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      withNodeAffinity(nodeAffinity): { envoy+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { envoy+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      withPodAffinity(podAffinity): { envoy+: { affinity+: { podAffinity: podAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { envoy+: { affinity+: { podAffinity+: podAffinity } } },
      withPodAntiAffinity(podAntiAffinity): { envoy+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { envoy+: { affinity+: { podAntiAffinity+: podAntiAffinity } } },
    },
    debug: {
      admin: {
        withEnabled(enabled): { envoy+: { debug+: { admin+: { enabled: enabled } } } },
        withPort(port): { envoy+: { debug+: { admin+: { port: port } } } },
      },
      withAdmin(admin): { envoy+: { debug+: { admin: admin } } },
      // **Note:** This function merges passed data with existing values
      withAdminMixin(admin): { envoy+: { debug+: { admin+: admin } } },
    },
    image: {
      withDigest(digest): { envoy+: { image+: { digest: digest } } },
      withOverride(override): { envoy+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { envoy+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { envoy+: { image+: { repository: repository } } },
      withTag(tag): { envoy+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { envoy+: { image+: { useDigest: useDigest } } },
    },
    livenessProbe: {
      withEnabled(enabled): { envoy+: { livenessProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { envoy+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { envoy+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { envoy+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      withTimeoutSeconds(timeoutSeconds): { envoy+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    log: {
      withAccessLogBufferSize(accessLogBufferSize): { envoy+: { log+: { accessLogBufferSize: accessLogBufferSize } } },
      withAccessLogEnabled(accessLogEnabled): { envoy+: { log+: { accessLogEnabled: accessLogEnabled } } },
      // Allowed values: `"trace"`, `"debug"`, `"info"`, `"warning"`, `"error"`, `"critical"`, `"off"`
      withDefaultLevel(defaultLevel): { envoy+: { log+: { defaultLevel: defaultLevel } } },
      withFormat(format): { envoy+: { log+: { format: format } } },
      withFormatJson(formatJson): { envoy+: { log+: { format_json: formatJson } } },
      // **Note:** This function merges passed data with existing values
      withFormatJsonMixin(formatJson): { envoy+: { log+: { format_json+: formatJson } } },
      withPath(path): { envoy+: { log+: { path: path } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { envoy+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { envoy+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { envoy+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraHostPathMounts(f): { envoy+: { extraHostPathMounts: std.map(f, super.extraHostPathMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { envoy+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { envoy+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { envoy+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { envoy+: { tolerations: std.map(f, super.tolerations) } },
    nodeLocality: {
      withEnabled(enabled): { envoy+: { nodeLocality+: { enabled: enabled } } },
    },
    nodeSelector: {
      withKubernetesIoOs(kubernetesIoOs): { envoy+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    podSecurityContext: {
      appArmorProfile: {
        withType(type): { envoy+: { podSecurityContext+: { appArmorProfile+: { type: type } } } },
      },
      withAppArmorProfile(appArmorProfile): { envoy+: { podSecurityContext+: { appArmorProfile: appArmorProfile } } },
      // **Note:** This function merges passed data with existing values
      withAppArmorProfileMixin(appArmorProfile): { envoy+: { podSecurityContext+: { appArmorProfile+: appArmorProfile } } },
    },
    prometheus: {
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { envoy+: { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { envoy+: { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Helpers to construct a single item of `relabelings`.
        relabelings: {
          // Transforms each element using the function f.
          mapSourceLabels(f): { sourceLabels: std.map(f, super.sourceLabels) },
          withAction(action): { action: action },
          withReplacement(replacement): { replacement: replacement },
          withSourceLabels(sourceLabels): { sourceLabels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          // **Note:** This function appends passed data to existing values
          withSourceLabelsMixin(sourceLabels): { sourceLabels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          withTargetLabel(targetLabel): { targetLabel: targetLabel },
        },
        withAnnotations(annotations): { envoy+: { prometheus+: { serviceMonitor+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { envoy+: { prometheus+: { serviceMonitor+: { annotations+: annotations } } } },
        withEnabled(enabled): { envoy+: { prometheus+: { serviceMonitor+: { enabled: enabled } } } },
        withInterval(interval): { envoy+: { prometheus+: { serviceMonitor+: { interval: interval } } } },
        withLabels(labels): { envoy+: { prometheus+: { serviceMonitor+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { envoy+: { prometheus+: { serviceMonitor+: { labels+: labels } } } },
        withMetricRelabelings(metricRelabelings): { envoy+: { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { envoy+: { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        withRelabelings(relabelings): { envoy+: { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { envoy+: { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        withScrapeTimeout(scrapeTimeout): { envoy+: { prometheus+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
      },
      withEnabled(enabled): { envoy+: { prometheus+: { enabled: enabled } } },
      withPort(port): { envoy+: { prometheus+: { port: port } } },
      withServiceMonitor(serviceMonitor): { envoy+: { prometheus+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { envoy+: { prometheus+: { serviceMonitor+: serviceMonitor } } },
    },
    readinessProbe: {
      withFailureThreshold(failureThreshold): { envoy+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { envoy+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { envoy+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      withTimeoutSeconds(timeoutSeconds): { envoy+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapEnvoy(f): { envoy+: { securityContext+: { capabilities+: { envoy: std.map(f, super.envoy) } } } },
        withEnvoy(envoy): { envoy+: { securityContext+: { capabilities+: { envoy: if std.isArray(v=envoy) then envoy else [envoy] } } } },
        // **Note:** This function appends passed data to existing values
        withEnvoyMixin(envoy): { envoy+: { securityContext+: { capabilities+: { envoy+: if std.isArray(v=envoy) then envoy else [envoy] } } } },
        withKeepCapNetBindService(keepCapNetBindService): { envoy+: { securityContext+: { capabilities+: { keepCapNetBindService: keepCapNetBindService } } } },
      },
      seLinuxOptions: {
        withLevel(level): { envoy+: { securityContext+: { seLinuxOptions+: { level: level } } } },
        withType(type): { envoy+: { securityContext+: { seLinuxOptions+: { type: type } } } },
      },
      withCapabilities(capabilities): { envoy+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { envoy+: { securityContext+: { capabilities+: capabilities } } },
      withPrivileged(privileged): { envoy+: { securityContext+: { privileged: privileged } } },
      withSeLinuxOptions(seLinuxOptions): { envoy+: { securityContext+: { seLinuxOptions: seLinuxOptions } } },
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { envoy+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } },
    },
    startupProbe: {
      withEnabled(enabled): { envoy+: { startupProbe+: { enabled: enabled } } },
      withFailureThreshold(failureThreshold): { envoy+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withInitialDelaySeconds(initialDelaySeconds): { envoy+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { envoy+: { startupProbe+: { periodSeconds: periodSeconds } } },
      withTimeoutSeconds(timeoutSeconds): { envoy+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Helpers to construct a single item of `tolerations`.
    tolerations: {
      withOperator(operator): { operator: operator },
    },
    updateStrategy: {
      rollingUpdate: {
        withMaxUnavailable(maxUnavailable): { envoy+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { envoy+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { envoy+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      withType(type): { envoy+: { updateStrategy+: { type: type } } },
    },
    withAffinity(affinity): { envoy+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { envoy+: { affinity+: affinity } },
    withAnnotations(annotations): { envoy+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { envoy+: { annotations+: annotations } },
    withBaseID(baseID): { envoy+: { baseID: baseID } },
    withBootstrapConfigMap(bootstrapConfigMap): { envoy+: { bootstrapConfigMap: bootstrapConfigMap } },
    withClusterMaxConnections(clusterMaxConnections): { envoy+: { clusterMaxConnections: clusterMaxConnections } },
    withClusterMaxPendingRequests(clusterMaxPendingRequests): { envoy+: { clusterMaxPendingRequests: clusterMaxPendingRequests } },
    withClusterMaxRequests(clusterMaxRequests): { envoy+: { clusterMaxRequests: clusterMaxRequests } },
    withConnectTimeoutSeconds(connectTimeoutSeconds): { envoy+: { connectTimeoutSeconds: connectTimeoutSeconds } },
    withDebug(debug): { envoy+: { debug: debug } },
    // **Note:** This function merges passed data with existing values
    withDebugMixin(debug): { envoy+: { debug+: debug } },
    withDnsPolicy(dnsPolicy): { envoy+: { dnsPolicy: dnsPolicy } },
    withEnabled(enabled): { envoy+: { enabled: enabled } },
    withExtraArgs(extraArgs): { envoy+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { envoy+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    withExtraContainers(extraContainers): { envoy+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { envoy+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnv(extraEnv): { envoy+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { envoy+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraHostPathMounts(extraHostPathMounts): { envoy+: { extraHostPathMounts: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraHostPathMountsMixin(extraHostPathMounts): { envoy+: { extraHostPathMounts+: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] } },
    withExtraVolumeMounts(extraVolumeMounts): { envoy+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { envoy+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { envoy+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { envoy+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withHealthPort(healthPort): { envoy+: { healthPort: healthPort } },
    withHttpRetryCount(httpRetryCount): { envoy+: { httpRetryCount: httpRetryCount } },
    withHttpUpstreamLingerTimeout(httpUpstreamLingerTimeout): { envoy+: { httpUpstreamLingerTimeout: httpUpstreamLingerTimeout } },
    withIdleTimeoutDurationSeconds(idleTimeoutDurationSeconds): { envoy+: { idleTimeoutDurationSeconds: idleTimeoutDurationSeconds } },
    withImage(image): { envoy+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { envoy+: { image+: image } },
    withInitContainers(initContainers): { envoy+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { envoy+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withInitialFetchTimeoutSeconds(initialFetchTimeoutSeconds): { envoy+: { initialFetchTimeoutSeconds: initialFetchTimeoutSeconds } },
    withLivenessProbe(livenessProbe): { envoy+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { envoy+: { livenessProbe+: livenessProbe } },
    withLog(log): { envoy+: { log: log } },
    // **Note:** This function merges passed data with existing values
    withLogMixin(log): { envoy+: { log+: log } },
    withMaxConcurrentRetries(maxConcurrentRetries): { envoy+: { maxConcurrentRetries: maxConcurrentRetries } },
    withMaxConnectionDurationSeconds(maxConnectionDurationSeconds): { envoy+: { maxConnectionDurationSeconds: maxConnectionDurationSeconds } },
    withMaxGlobalDownstreamConnections(maxGlobalDownstreamConnections): { envoy+: { maxGlobalDownstreamConnections: maxGlobalDownstreamConnections } },
    withMaxRequestsPerConnection(maxRequestsPerConnection): { envoy+: { maxRequestsPerConnection: maxRequestsPerConnection } },
    withMinReadySeconds(minReadySeconds): { envoy+: { minReadySeconds: minReadySeconds } },
    withNodeLocality(nodeLocality): { envoy+: { nodeLocality: nodeLocality } },
    // **Note:** This function merges passed data with existing values
    withNodeLocalityMixin(nodeLocality): { envoy+: { nodeLocality+: nodeLocality } },
    withNodeSelector(nodeSelector): { envoy+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { envoy+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { envoy+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { envoy+: { podAnnotations+: podAnnotations } },
    withPodLabels(podLabels): { envoy+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { envoy+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { envoy+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { envoy+: { podSecurityContext+: podSecurityContext } },
    withPolicyRestoreTimeoutDuration(policyRestoreTimeoutDuration): { envoy+: { policyRestoreTimeoutDuration: policyRestoreTimeoutDuration } },
    withPriorityClassName(priorityClassName): { envoy+: { priorityClassName: priorityClassName } },
    withPrometheus(prometheus): { envoy+: { prometheus: prometheus } },
    // **Note:** This function merges passed data with existing values
    withPrometheusMixin(prometheus): { envoy+: { prometheus+: prometheus } },
    withReadinessProbe(readinessProbe): { envoy+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { envoy+: { readinessProbe+: readinessProbe } },
    withResources(resources): { envoy+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { envoy+: { resources+: resources } },
    withRollOutPods(rollOutPods): { envoy+: { rollOutPods: rollOutPods } },
    withSecurityContext(securityContext): { envoy+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { envoy+: { securityContext+: securityContext } },
    withStartupProbe(startupProbe): { envoy+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { envoy+: { startupProbe+: startupProbe } },
    withStreamIdleTimeoutDurationSeconds(streamIdleTimeoutDurationSeconds): { envoy+: { streamIdleTimeoutDurationSeconds: streamIdleTimeoutDurationSeconds } },
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { envoy+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { envoy+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { envoy+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withUpdateStrategy(updateStrategy): { envoy+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { envoy+: { updateStrategy+: updateStrategy } },
    withUseOriginalSourceAddress(useOriginalSourceAddress): { envoy+: { useOriginalSourceAddress: useOriginalSourceAddress } },
    // Allowed values: `"split"`, `"ads"`, `"strict-ads"`
    withXdsMode(xdsMode): { envoy+: { xdsMode: xdsMode } },
    withXffNumTrustedHopsL7PolicyEgress(xffNumTrustedHopsL7PolicyEgress): { envoy+: { xffNumTrustedHopsL7PolicyEgress: xffNumTrustedHopsL7PolicyEgress } },
    withXffNumTrustedHopsL7PolicyIngress(xffNumTrustedHopsL7PolicyIngress): { envoy+: { xffNumTrustedHopsL7PolicyIngress: xffNumTrustedHopsL7PolicyIngress } },
  },
  envoyConfig: {
    secretsNamespace: {
      withCreate(create): { envoyConfig+: { secretsNamespace+: { create: create } } },
      withName(name): { envoyConfig+: { secretsNamespace+: { name: name } } },
    },
    withEnabled(enabled): { envoyConfig+: { enabled: enabled } },
    withRetryInterval(retryInterval): { envoyConfig+: { retryInterval: retryInterval } },
    withSecretsNamespace(secretsNamespace): { envoyConfig+: { secretsNamespace: secretsNamespace } },
    // **Note:** This function merges passed data with existing values
    withSecretsNamespaceMixin(secretsNamespace): { envoyConfig+: { secretsNamespace+: secretsNamespace } },
  },
  etcd: {
    // Transforms each element using the function f.
    mapEndpoints(f): { etcd+: { endpoints: std.map(f, super.endpoints) } },
    withEnabled(enabled): { etcd+: { enabled: enabled } },
    withEndpoints(endpoints): { etcd+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { etcd+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withSsl(ssl): { etcd+: { ssl: ssl } },
  },
  gatewayAPI: {
    gatewayClass: {
      withCreate(create): { gatewayAPI+: { gatewayClass+: { create: create } } },
    },
    hostNetwork: {
      nodes: {
        withMatchLabels(matchLabels): { gatewayAPI+: { hostNetwork+: { nodes+: { matchLabels: matchLabels } } } },
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { gatewayAPI+: { hostNetwork+: { nodes+: { matchLabels+: matchLabels } } } },
      },
      withEnabled(enabled): { gatewayAPI+: { hostNetwork+: { enabled: enabled } } },
      withNodes(nodes): { gatewayAPI+: { hostNetwork+: { nodes: nodes } } },
      // **Note:** This function merges passed data with existing values
      withNodesMixin(nodes): { gatewayAPI+: { hostNetwork+: { nodes+: nodes } } },
    },
    secretsNamespace: {
      withCreate(create): { gatewayAPI+: { secretsNamespace+: { create: create } } },
      withName(name): { gatewayAPI+: { secretsNamespace+: { name: name } } },
      withSync(sync): { gatewayAPI+: { secretsNamespace+: { sync: sync } } },
    },
    withEnableAlpn(enableAlpn): { gatewayAPI+: { enableAlpn: enableAlpn } },
    withEnableAppProtocol(enableAppProtocol): { gatewayAPI+: { enableAppProtocol: enableAppProtocol } },
    withEnableProxyProtocol(enableProxyProtocol): { gatewayAPI+: { enableProxyProtocol: enableProxyProtocol } },
    withEnabled(enabled): { gatewayAPI+: { enabled: enabled } },
    withExternalTrafficPolicy(externalTrafficPolicy): { gatewayAPI+: { externalTrafficPolicy: externalTrafficPolicy } },
    withGatewayClass(gatewayClass): { gatewayAPI+: { gatewayClass: gatewayClass } },
    // **Note:** This function merges passed data with existing values
    withGatewayClassMixin(gatewayClass): { gatewayAPI+: { gatewayClass+: gatewayClass } },
    withHostNetwork(hostNetwork): { gatewayAPI+: { hostNetwork: hostNetwork } },
    // **Note:** This function merges passed data with existing values
    withHostNetworkMixin(hostNetwork): { gatewayAPI+: { hostNetwork+: hostNetwork } },
    withSecretsNamespace(secretsNamespace): { gatewayAPI+: { secretsNamespace: secretsNamespace } },
    // **Note:** This function merges passed data with existing values
    withSecretsNamespaceMixin(secretsNamespace): { gatewayAPI+: { secretsNamespace+: secretsNamespace } },
    withUseRemoteAddress(useRemoteAddress): { gatewayAPI+: { useRemoteAddress: useRemoteAddress } },
    withXffNumTrustedHops(xffNumTrustedHops): { gatewayAPI+: { xffNumTrustedHops: xffNumTrustedHops } },
  },
  gke: {
    withEnabled(enabled): { gke+: { enabled: enabled } },
  },
  hostFirewall: {
    withEnabled(enabled): { hostFirewall+: { enabled: enabled } },
  },
  hubble: {
    dropEventEmitter: {
      // Transforms each element using the function f.
      mapReasons(f): { hubble+: { dropEventEmitter+: { reasons: std.map(f, super.reasons) } } },
      withEnabled(enabled): { hubble+: { dropEventEmitter+: { enabled: enabled } } },
      withInterval(interval): { hubble+: { dropEventEmitter+: { interval: interval } } },
      withReasons(reasons): { hubble+: { dropEventEmitter+: { reasons: if std.isArray(v=reasons) then reasons else [reasons] } } },
      // **Note:** This function appends passed data to existing values
      withReasonsMixin(reasons): { hubble+: { dropEventEmitter+: { reasons+: if std.isArray(v=reasons) then reasons else [reasons] } } },
    },
    export: {
      dynamic: {
        config: {
          // Helpers to construct a single item of `content`.
          content: {
            // Transforms each element using the function f.
            mapExcludeFilters(f): { excludeFilters: std.map(f, super.excludeFilters) },
            // Transforms each element using the function f.
            mapFieldAggregate(f): { fieldAggregate: std.map(f, super.fieldAggregate) },
            // Transforms each element using the function f.
            mapFieldMask(f): { fieldMask: std.map(f, super.fieldMask) },
            // Transforms each element using the function f.
            mapIncludeFilters(f): { includeFilters: std.map(f, super.includeFilters) },
            withAggregationInterval(aggregationInterval): { aggregationInterval: aggregationInterval },
            withExcludeFilters(excludeFilters): { excludeFilters: if std.isArray(v=excludeFilters) then excludeFilters else [excludeFilters] },
            // **Note:** This function appends passed data to existing values
            withExcludeFiltersMixin(excludeFilters): { excludeFilters+: if std.isArray(v=excludeFilters) then excludeFilters else [excludeFilters] },
            withFieldAggregate(fieldAggregate): { fieldAggregate: if std.isArray(v=fieldAggregate) then fieldAggregate else [fieldAggregate] },
            // **Note:** This function appends passed data to existing values
            withFieldAggregateMixin(fieldAggregate): { fieldAggregate+: if std.isArray(v=fieldAggregate) then fieldAggregate else [fieldAggregate] },
            withFieldMask(fieldMask): { fieldMask: if std.isArray(v=fieldMask) then fieldMask else [fieldMask] },
            // **Note:** This function appends passed data to existing values
            withFieldMaskMixin(fieldMask): { fieldMask+: if std.isArray(v=fieldMask) then fieldMask else [fieldMask] },
            withFileCompress(fileCompress): { fileCompress: fileCompress },
            withFileMaxBackups(fileMaxBackups): { fileMaxBackups: fileMaxBackups },
            withFileMaxSizeMb(fileMaxSizeMb): { fileMaxSizeMb: fileMaxSizeMb },
            withFilePath(filePath): { filePath: filePath },
            withIncludeFilters(includeFilters): { includeFilters: if std.isArray(v=includeFilters) then includeFilters else [includeFilters] },
            // **Note:** This function appends passed data to existing values
            withIncludeFiltersMixin(includeFilters): { includeFilters+: if std.isArray(v=includeFilters) then includeFilters else [includeFilters] },
            withName(name): { name: name },
          },
          // Transforms each element using the function f.
          mapContent(f): { hubble+: { export+: { dynamic+: { config+: { content: std.map(f, super.content) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapContentByName(name, transformFunc): { hubble+: { export+: { dynamic+: { config+: { content: [if c.name == name then transformFunc(c) else c for c in super.content] } } } } },
          withConfigMapName(configMapName): { hubble+: { export+: { dynamic+: { config+: { configMapName: configMapName } } } } },
          withContent(content): { hubble+: { export+: { dynamic+: { config+: { content: if std.isArray(v=content) then content else [content] } } } } },
          // **Note:** This function appends passed data to existing values
          withContentMixin(content): { hubble+: { export+: { dynamic+: { config+: { content+: if std.isArray(v=content) then content else [content] } } } } },
          withCreateConfigMap(createConfigMap): { hubble+: { export+: { dynamic+: { config+: { createConfigMap: createConfigMap } } } } },
        },
        withConfig(config): { hubble+: { export+: { dynamic+: { config: config } } } },
        // **Note:** This function merges passed data with existing values
        withConfigMixin(config): { hubble+: { export+: { dynamic+: { config+: config } } } },
        withEnabled(enabled): { hubble+: { export+: { dynamic+: { enabled: enabled } } } },
      },
      static: {
        // Transforms each element using the function f.
        mapAllowList(f): { hubble+: { export+: { static+: { allowList: std.map(f, super.allowList) } } } },
        // Transforms each element using the function f.
        mapDenyList(f): { hubble+: { export+: { static+: { denyList: std.map(f, super.denyList) } } } },
        // Transforms each element using the function f.
        mapFieldAggregate(f): { hubble+: { export+: { static+: { fieldAggregate: std.map(f, super.fieldAggregate) } } } },
        // Transforms each element using the function f.
        mapFieldMask(f): { hubble+: { export+: { static+: { fieldMask: std.map(f, super.fieldMask) } } } },
        withAggregationInterval(aggregationInterval): { hubble+: { export+: { static+: { aggregationInterval: aggregationInterval } } } },
        withAllowList(allowList): { hubble+: { export+: { static+: { allowList: if std.isArray(v=allowList) then allowList else [allowList] } } } },
        // **Note:** This function appends passed data to existing values
        withAllowListMixin(allowList): { hubble+: { export+: { static+: { allowList+: if std.isArray(v=allowList) then allowList else [allowList] } } } },
        withDenyList(denyList): { hubble+: { export+: { static+: { denyList: if std.isArray(v=denyList) then denyList else [denyList] } } } },
        // **Note:** This function appends passed data to existing values
        withDenyListMixin(denyList): { hubble+: { export+: { static+: { denyList+: if std.isArray(v=denyList) then denyList else [denyList] } } } },
        withEnabled(enabled): { hubble+: { export+: { static+: { enabled: enabled } } } },
        withFieldAggregate(fieldAggregate): { hubble+: { export+: { static+: { fieldAggregate: if std.isArray(v=fieldAggregate) then fieldAggregate else [fieldAggregate] } } } },
        // **Note:** This function appends passed data to existing values
        withFieldAggregateMixin(fieldAggregate): { hubble+: { export+: { static+: { fieldAggregate+: if std.isArray(v=fieldAggregate) then fieldAggregate else [fieldAggregate] } } } },
        withFieldMask(fieldMask): { hubble+: { export+: { static+: { fieldMask: if std.isArray(v=fieldMask) then fieldMask else [fieldMask] } } } },
        // **Note:** This function appends passed data to existing values
        withFieldMaskMixin(fieldMask): { hubble+: { export+: { static+: { fieldMask+: if std.isArray(v=fieldMask) then fieldMask else [fieldMask] } } } },
        withFileCompress(fileCompress): { hubble+: { export+: { static+: { fileCompress: fileCompress } } } },
        withFileMaxBackups(fileMaxBackups): { hubble+: { export+: { static+: { fileMaxBackups: fileMaxBackups } } } },
        withFileMaxSizeMb(fileMaxSizeMb): { hubble+: { export+: { static+: { fileMaxSizeMb: fileMaxSizeMb } } } },
        withFilePath(filePath): { hubble+: { export+: { static+: { filePath: filePath } } } },
      },
      withDynamic(dynamic): { hubble+: { export+: { dynamic: dynamic } } },
      // **Note:** This function merges passed data with existing values
      withDynamicMixin(dynamic): { hubble+: { export+: { dynamic+: dynamic } } },
      withStatic(static): { hubble+: { export+: { static: static } } },
      // **Note:** This function merges passed data with existing values
      withStaticMixin(static): { hubble+: { export+: { static+: static } } },
    },
    metrics: {
      dashboards: {
        withAnnotations(annotations): { hubble+: { metrics+: { dashboards+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { hubble+: { metrics+: { dashboards+: { annotations+: annotations } } } },
        withEnabled(enabled): { hubble+: { metrics+: { dashboards+: { enabled: enabled } } } },
        withLabel(label): { hubble+: { metrics+: { dashboards+: { label: label } } } },
        withLabelValue(labelValue): { hubble+: { metrics+: { dashboards+: { labelValue: labelValue } } } },
        withNamespace(namespace): { hubble+: { metrics+: { dashboards+: { namespace: namespace } } } },
      },
      dynamic: {
        config: {
          // Transforms each element using the function f.
          mapContent(f): { hubble+: { metrics+: { dynamic+: { config+: { content: std.map(f, super.content) } } } } },
          withConfigMapName(configMapName): { hubble+: { metrics+: { dynamic+: { config+: { configMapName: configMapName } } } } },
          withContent(content): { hubble+: { metrics+: { dynamic+: { config+: { content: if std.isArray(v=content) then content else [content] } } } } },
          // **Note:** This function appends passed data to existing values
          withContentMixin(content): { hubble+: { metrics+: { dynamic+: { config+: { content+: if std.isArray(v=content) then content else [content] } } } } },
          withCreateConfigMap(createConfigMap): { hubble+: { metrics+: { dynamic+: { config+: { createConfigMap: createConfigMap } } } } },
        },
        withConfig(config): { hubble+: { metrics+: { dynamic+: { config: config } } } },
        // **Note:** This function merges passed data with existing values
        withConfigMixin(config): { hubble+: { metrics+: { dynamic+: { config+: config } } } },
        withEnabled(enabled): { hubble+: { metrics+: { dynamic+: { enabled: enabled } } } },
      },
      // Transforms each element using the function f.
      mapEnabled(f): { hubble+: { metrics+: { enabled: std.map(f, super.enabled) } } },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { hubble+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { hubble+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Helpers to construct a single item of `relabelings`.
        relabelings: {
          // Transforms each element using the function f.
          mapSourceLabels(f): { sourceLabels: std.map(f, super.sourceLabels) },
          withAction(action): { action: action },
          withReplacement(replacement): { replacement: replacement },
          withSourceLabels(sourceLabels): { sourceLabels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          // **Note:** This function appends passed data to existing values
          withSourceLabelsMixin(sourceLabels): { sourceLabels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          withTargetLabel(targetLabel): { targetLabel: targetLabel },
        },
        withAnnotations(annotations): { hubble+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { hubble+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        withEnabled(enabled): { hubble+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        withInterval(interval): { hubble+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        withJobLabel(jobLabel): { hubble+: { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } } },
        withLabels(labels): { hubble+: { metrics+: { serviceMonitor+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { hubble+: { metrics+: { serviceMonitor+: { labels+: labels } } } },
        withMetricRelabelings(metricRelabelings): { hubble+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { hubble+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        withRelabelings(relabelings): { hubble+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { hubble+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        withScrapeTimeout(scrapeTimeout): { hubble+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        withTlsConfig(tlsConfig): { hubble+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { hubble+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      tls: {
        server: {
          // Transforms each element using the function f.
          mapExtraDnsNames(f): { hubble+: { metrics+: { tls+: { server+: { extraDnsNames: std.map(f, super.extraDnsNames) } } } } },
          // Transforms each element using the function f.
          mapExtraIpAddresses(f): { hubble+: { metrics+: { tls+: { server+: { extraIpAddresses: std.map(f, super.extraIpAddresses) } } } } },
          mtls: {
            withEnabled(enabled): { hubble+: { metrics+: { tls+: { server+: { mtls+: { enabled: enabled } } } } } },
            withKey(key): { hubble+: { metrics+: { tls+: { server+: { mtls+: { key: key } } } } } },
            withName(name): { hubble+: { metrics+: { tls+: { server+: { mtls+: { name: name } } } } } },
            withUseSecret(useSecret): { hubble+: { metrics+: { tls+: { server+: { mtls+: { useSecret: useSecret } } } } } },
          },
          withCert(cert): { hubble+: { metrics+: { tls+: { server+: { cert: cert } } } } },
          withExistingSecret(existingSecret): { hubble+: { metrics+: { tls+: { server+: { existingSecret: existingSecret } } } } },
          withExtraDnsNames(extraDnsNames): { hubble+: { metrics+: { tls+: { server+: { extraDnsNames: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraDnsNamesMixin(extraDnsNames): { hubble+: { metrics+: { tls+: { server+: { extraDnsNames+: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } },
          withExtraIpAddresses(extraIpAddresses): { hubble+: { metrics+: { tls+: { server+: { extraIpAddresses: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraIpAddressesMixin(extraIpAddresses): { hubble+: { metrics+: { tls+: { server+: { extraIpAddresses+: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } },
          withKey(key): { hubble+: { metrics+: { tls+: { server+: { key: key } } } } },
          withMtls(mtls): { hubble+: { metrics+: { tls+: { server+: { mtls: mtls } } } } },
          // **Note:** This function merges passed data with existing values
          withMtlsMixin(mtls): { hubble+: { metrics+: { tls+: { server+: { mtls+: mtls } } } } },
        },
        withEnabled(enabled): { hubble+: { metrics+: { tls+: { enabled: enabled } } } },
        withServer(server): { hubble+: { metrics+: { tls+: { server: server } } } },
        // **Note:** This function merges passed data with existing values
        withServerMixin(server): { hubble+: { metrics+: { tls+: { server+: server } } } },
      },
      withDashboards(dashboards): { hubble+: { metrics+: { dashboards: dashboards } } },
      // **Note:** This function merges passed data with existing values
      withDashboardsMixin(dashboards): { hubble+: { metrics+: { dashboards+: dashboards } } },
      withDynamic(dynamic): { hubble+: { metrics+: { dynamic: dynamic } } },
      // **Note:** This function merges passed data with existing values
      withDynamicMixin(dynamic): { hubble+: { metrics+: { dynamic+: dynamic } } },
      withEnableOpenMetrics(enableOpenMetrics): { hubble+: { metrics+: { enableOpenMetrics: enableOpenMetrics } } },
      withEnabled(enabled): { hubble+: { metrics+: { enabled: if std.isArray(v=enabled) then enabled else [enabled] } } },
      // **Note:** This function appends passed data to existing values
      withEnabledMixin(enabled): { hubble+: { metrics+: { enabled+: if std.isArray(v=enabled) then enabled else [enabled] } } },
      withPort(port): { hubble+: { metrics+: { port: port } } },
      withServiceAnnotations(serviceAnnotations): { hubble+: { metrics+: { serviceAnnotations: serviceAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withServiceAnnotationsMixin(serviceAnnotations): { hubble+: { metrics+: { serviceAnnotations+: serviceAnnotations } } },
      withServiceMonitor(serviceMonitor): { hubble+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { hubble+: { metrics+: { serviceMonitor+: serviceMonitor } } },
      withTls(tls): { hubble+: { metrics+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { hubble+: { metrics+: { tls+: tls } } },
    },
    networkPolicyCorrelation: {
      withEnabled(enabled): { hubble+: { networkPolicyCorrelation+: { enabled: enabled } } },
    },
    peerService: {
      withClusterDomain(clusterDomain): { hubble+: { peerService+: { clusterDomain: clusterDomain } } },
      withTargetPort(targetPort): { hubble+: { peerService+: { targetPort: targetPort } } },
    },
    redact: {
      http: {
        headers: {
          // Transforms each element using the function f.
          mapAllow(f): { hubble+: { redact+: { http+: { headers+: { allow: std.map(f, super.allow) } } } } },
          // Transforms each element using the function f.
          mapDeny(f): { hubble+: { redact+: { http+: { headers+: { deny: std.map(f, super.deny) } } } } },
          withAllow(allow): { hubble+: { redact+: { http+: { headers+: { allow: if std.isArray(v=allow) then allow else [allow] } } } } },
          // **Note:** This function appends passed data to existing values
          withAllowMixin(allow): { hubble+: { redact+: { http+: { headers+: { allow+: if std.isArray(v=allow) then allow else [allow] } } } } },
          withDeny(deny): { hubble+: { redact+: { http+: { headers+: { deny: if std.isArray(v=deny) then deny else [deny] } } } } },
          // **Note:** This function appends passed data to existing values
          withDenyMixin(deny): { hubble+: { redact+: { http+: { headers+: { deny+: if std.isArray(v=deny) then deny else [deny] } } } } },
        },
        withHeaders(headers): { hubble+: { redact+: { http+: { headers: headers } } } },
        // **Note:** This function merges passed data with existing values
        withHeadersMixin(headers): { hubble+: { redact+: { http+: { headers+: headers } } } },
        withUrlQuery(urlQuery): { hubble+: { redact+: { http+: { urlQuery: urlQuery } } } },
        withUserInfo(userInfo): { hubble+: { redact+: { http+: { userInfo: userInfo } } } },
      },
      withEnabled(enabled): { hubble+: { redact+: { enabled: enabled } } },
      withHttp(http): { hubble+: { redact+: { http: http } } },
      // **Note:** This function merges passed data with existing values
      withHttpMixin(http): { hubble+: { redact+: { http+: http } } },
    },
    relay: {
      affinity: {
        podAffinity: {
          // Transforms each element using the function f.
          mapRequiredDuringSchedulingIgnoredDuringExecution(f): { hubble+: { relay+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } } },
          // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
          requiredDuringSchedulingIgnoredDuringExecution: {
            labelSelector: {
              matchLabels: {
                withK8sApp(k8sApp): { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } },
              },
              withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
              // **Note:** This function merges passed data with existing values
              withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
            },
            withLabelSelector(labelSelector): { labelSelector: labelSelector },
            // **Note:** This function merges passed data with existing values
            withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
            withTopologyKey(topologyKey): { topologyKey: topologyKey },
          },
          withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { hubble+: { relay+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } } },
          // **Note:** This function appends passed data to existing values
          withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { hubble+: { relay+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } } },
        },
        withPodAffinity(podAffinity): { hubble+: { relay+: { affinity+: { podAffinity: podAffinity } } } },
        // **Note:** This function merges passed data with existing values
        withPodAffinityMixin(podAffinity): { hubble+: { relay+: { affinity+: { podAffinity+: podAffinity } } } },
      },
      gops: {
        withEnabled(enabled): { hubble+: { relay+: { gops+: { enabled: enabled } } } },
        withPort(port): { hubble+: { relay+: { gops+: { port: port } } } },
      },
      image: {
        withDigest(digest): { hubble+: { relay+: { image+: { digest: digest } } } },
        withOverride(override): { hubble+: { relay+: { image+: { override: override } } } },
        withPullPolicy(pullPolicy): { hubble+: { relay+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { hubble+: { relay+: { image+: { repository: repository } } } },
        withTag(tag): { hubble+: { relay+: { image+: { tag: tag } } } },
        withUseDigest(useDigest): { hubble+: { relay+: { image+: { useDigest: useDigest } } } },
      },
      logOptions: {
        withFormat(format): { hubble+: { relay+: { logOptions+: { format: format } } } },
        withLevel(level): { hubble+: { relay+: { logOptions+: { level: level } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnv(f): { hubble+: { relay+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { hubble+: { relay+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { hubble+: { relay+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { hubble+: { relay+: { tolerations: std.map(f, super.tolerations) } } },
      // Transforms each element using the function f.
      mapTopologySpreadConstraints(f): { hubble+: { relay+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } } },
      nodeSelector: {
        withKubernetesIoOs(kubernetesIoOs): { hubble+: { relay+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } } },
      },
      podDisruptionBudget: {
        withEnabled(enabled): { hubble+: { relay+: { podDisruptionBudget+: { enabled: enabled } } } },
        withMaxUnavailable(maxUnavailable): { hubble+: { relay+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } } },
        withMinAvailable(minAvailable): { hubble+: { relay+: { podDisruptionBudget+: { minAvailable: minAvailable } } } },
        withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { hubble+: { relay+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } } },
      },
      podSecurityContext: {
        seccompProfile: {
          withType(type): { hubble+: { relay+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        withFsGroup(fsGroup): { hubble+: { relay+: { podSecurityContext+: { fsGroup: fsGroup } } } },
        withSeccompProfile(seccompProfile): { hubble+: { relay+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { hubble+: { relay+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      pprof: {
        withAddress(address): { hubble+: { relay+: { pprof+: { address: address } } } },
        withBlockProfileRate(blockProfileRate): { hubble+: { relay+: { pprof+: { blockProfileRate: blockProfileRate } } } },
        withEnabled(enabled): { hubble+: { relay+: { pprof+: { enabled: enabled } } } },
        withMutexProfileFraction(mutexProfileFraction): { hubble+: { relay+: { pprof+: { mutexProfileFraction: mutexProfileFraction } } } },
        withPort(port): { hubble+: { relay+: { pprof+: { port: port } } } },
      },
      prometheus: {
        serviceMonitor: {
          // Transforms each element using the function f.
          mapMetricRelabelings(f): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } } },
          // Transforms each element using the function f.
          mapRelabelings(f): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } } },
          withAnnotations(annotations): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { annotations: annotations } } } } },
          // **Note:** This function merges passed data with existing values
          withAnnotationsMixin(annotations): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { annotations+: annotations } } } } },
          withEnabled(enabled): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { enabled: enabled } } } } },
          withInterval(interval): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { interval: interval } } } } },
          withLabels(labels): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { labels: labels } } } } },
          // **Note:** This function merges passed data with existing values
          withLabelsMixin(labels): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { labels+: labels } } } } },
          withMetricRelabelings(metricRelabelings): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } },
          // **Note:** This function appends passed data to existing values
          withMetricRelabelingsMixin(metricRelabelings): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } } },
          withRelabelings(relabelings): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } },
          // **Note:** This function appends passed data to existing values
          withRelabelingsMixin(relabelings): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } } },
          withScrapeTimeout(scrapeTimeout): { hubble+: { relay+: { prometheus+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } } },
        },
        withEnabled(enabled): { hubble+: { relay+: { prometheus+: { enabled: enabled } } } },
        withPort(port): { hubble+: { relay+: { prometheus+: { port: port } } } },
        withServiceMonitor(serviceMonitor): { hubble+: { relay+: { prometheus+: { serviceMonitor: serviceMonitor } } } },
        // **Note:** This function merges passed data with existing values
        withServiceMonitorMixin(serviceMonitor): { hubble+: { relay+: { prometheus+: { serviceMonitor+: serviceMonitor } } } },
      },
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { hubble+: { relay+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { hubble+: { relay+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { hubble+: { relay+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          withType(type): { hubble+: { relay+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hubble+: { relay+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { hubble+: { relay+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { hubble+: { relay+: { securityContext+: { capabilities+: capabilities } } } },
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { hubble+: { relay+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        withRunAsGroup(runAsGroup): { hubble+: { relay+: { securityContext+: { runAsGroup: runAsGroup } } } },
        withRunAsNonRoot(runAsNonRoot): { hubble+: { relay+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withRunAsUser(runAsUser): { hubble+: { relay+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { hubble+: { relay+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { hubble+: { relay+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      service: {
        withNodePort(nodePort): { hubble+: { relay+: { service+: { nodePort: nodePort } } } },
        withType(type): { hubble+: { relay+: { service+: { type: type } } } },
      },
      tls: {
        client: {
          withCert(cert): { hubble+: { relay+: { tls+: { client+: { cert: cert } } } } },
          withExistingSecret(existingSecret): { hubble+: { relay+: { tls+: { client+: { existingSecret: existingSecret } } } } },
          withKey(key): { hubble+: { relay+: { tls+: { client+: { key: key } } } } },
        },
        server: {
          // Transforms each element using the function f.
          mapExtraDnsNames(f): { hubble+: { relay+: { tls+: { server+: { extraDnsNames: std.map(f, super.extraDnsNames) } } } } },
          // Transforms each element using the function f.
          mapExtraIpAddresses(f): { hubble+: { relay+: { tls+: { server+: { extraIpAddresses: std.map(f, super.extraIpAddresses) } } } } },
          withCert(cert): { hubble+: { relay+: { tls+: { server+: { cert: cert } } } } },
          withEnabled(enabled): { hubble+: { relay+: { tls+: { server+: { enabled: enabled } } } } },
          withExistingSecret(existingSecret): { hubble+: { relay+: { tls+: { server+: { existingSecret: existingSecret } } } } },
          withExtraDnsNames(extraDnsNames): { hubble+: { relay+: { tls+: { server+: { extraDnsNames: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraDnsNamesMixin(extraDnsNames): { hubble+: { relay+: { tls+: { server+: { extraDnsNames+: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } } },
          withExtraIpAddresses(extraIpAddresses): { hubble+: { relay+: { tls+: { server+: { extraIpAddresses: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraIpAddressesMixin(extraIpAddresses): { hubble+: { relay+: { tls+: { server+: { extraIpAddresses+: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } } },
          withKey(key): { hubble+: { relay+: { tls+: { server+: { key: key } } } } },
          withMtls(mtls): { hubble+: { relay+: { tls+: { server+: { mtls: mtls } } } } },
          withRelayName(relayName): { hubble+: { relay+: { tls+: { server+: { relayName: relayName } } } } },
        },
        withClient(client): { hubble+: { relay+: { tls+: { client: client } } } },
        // **Note:** This function merges passed data with existing values
        withClientMixin(client): { hubble+: { relay+: { tls+: { client+: client } } } },
        withServer(server): { hubble+: { relay+: { tls+: { server: server } } } },
        // **Note:** This function merges passed data with existing values
        withServerMixin(server): { hubble+: { relay+: { tls+: { server+: server } } } },
      },
      updateStrategy: {
        rollingUpdate: {
          withMaxUnavailable(maxUnavailable): { hubble+: { relay+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } } },
        },
        withRollingUpdate(rollingUpdate): { hubble+: { relay+: { updateStrategy+: { rollingUpdate: rollingUpdate } } } },
        // **Note:** This function merges passed data with existing values
        withRollingUpdateMixin(rollingUpdate): { hubble+: { relay+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } } },
        withType(type): { hubble+: { relay+: { updateStrategy+: { type: type } } } },
      },
      withAffinity(affinity): { hubble+: { relay+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { hubble+: { relay+: { affinity+: affinity } } },
      withAnnotations(annotations): { hubble+: { relay+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { hubble+: { relay+: { annotations+: annotations } } },
      withEnabled(enabled): { hubble+: { relay+: { enabled: enabled } } },
      withExtraEnv(extraEnv): { hubble+: { relay+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { hubble+: { relay+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      withExtraVolumeMounts(extraVolumeMounts): { hubble+: { relay+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { hubble+: { relay+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      withExtraVolumes(extraVolumes): { hubble+: { relay+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { hubble+: { relay+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withGops(gops): { hubble+: { relay+: { gops: gops } } },
      // **Note:** This function merges passed data with existing values
      withGopsMixin(gops): { hubble+: { relay+: { gops+: gops } } },
      withImage(image): { hubble+: { relay+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { hubble+: { relay+: { image+: image } } },
      withListenHost(listenHost): { hubble+: { relay+: { listenHost: listenHost } } },
      withListenPort(listenPort): { hubble+: { relay+: { listenPort: listenPort } } },
      withLogOptions(logOptions): { hubble+: { relay+: { logOptions: logOptions } } },
      // **Note:** This function merges passed data with existing values
      withLogOptionsMixin(logOptions): { hubble+: { relay+: { logOptions+: logOptions } } },
      withNodeSelector(nodeSelector): { hubble+: { relay+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { hubble+: { relay+: { nodeSelector+: nodeSelector } } },
      withPodAnnotations(podAnnotations): { hubble+: { relay+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { hubble+: { relay+: { podAnnotations+: podAnnotations } } },
      withPodDisruptionBudget(podDisruptionBudget): { hubble+: { relay+: { podDisruptionBudget: podDisruptionBudget } } },
      // **Note:** This function merges passed data with existing values
      withPodDisruptionBudgetMixin(podDisruptionBudget): { hubble+: { relay+: { podDisruptionBudget+: podDisruptionBudget } } },
      withPodLabels(podLabels): { hubble+: { relay+: { podLabels: podLabels } } },
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { hubble+: { relay+: { podLabels+: podLabels } } },
      withPodSecurityContext(podSecurityContext): { hubble+: { relay+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { hubble+: { relay+: { podSecurityContext+: podSecurityContext } } },
      withPprof(pprof): { hubble+: { relay+: { pprof: pprof } } },
      // **Note:** This function merges passed data with existing values
      withPprofMixin(pprof): { hubble+: { relay+: { pprof+: pprof } } },
      withPriorityClassName(priorityClassName): { hubble+: { relay+: { priorityClassName: priorityClassName } } },
      withPrometheus(prometheus): { hubble+: { relay+: { prometheus: prometheus } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusMixin(prometheus): { hubble+: { relay+: { prometheus+: prometheus } } },
      withReplicas(replicas): { hubble+: { relay+: { replicas: replicas } } },
      withResources(resources): { hubble+: { relay+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { hubble+: { relay+: { resources+: resources } } },
      withRetryTimeout(retryTimeout): { hubble+: { relay+: { retryTimeout: retryTimeout } } },
      withRollOutPods(rollOutPods): { hubble+: { relay+: { rollOutPods: rollOutPods } } },
      withSecurityContext(securityContext): { hubble+: { relay+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { hubble+: { relay+: { securityContext+: securityContext } } },
      withService(service): { hubble+: { relay+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { hubble+: { relay+: { service+: service } } },
      withSortBufferDrainTimeout(sortBufferDrainTimeout): { hubble+: { relay+: { sortBufferDrainTimeout: sortBufferDrainTimeout } } },
      withSortBufferLenMax(sortBufferLenMax): { hubble+: { relay+: { sortBufferLenMax: sortBufferLenMax } } },
      withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { hubble+: { relay+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } } },
      withTls(tls): { hubble+: { relay+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { hubble+: { relay+: { tls+: tls } } },
      withTolerations(tolerations): { hubble+: { relay+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { hubble+: { relay+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      withTopologySpreadConstraints(topologySpreadConstraints): { hubble+: { relay+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      // **Note:** This function appends passed data to existing values
      withTopologySpreadConstraintsMixin(topologySpreadConstraints): { hubble+: { relay+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      withUpdateStrategy(updateStrategy): { hubble+: { relay+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { hubble+: { relay+: { updateStrategy+: updateStrategy } } },
    },
    tls: {
      auto: {
        withCertManagerIssuerRef(certManagerIssuerRef): { hubble+: { tls+: { auto+: { certManagerIssuerRef: certManagerIssuerRef } } } },
        // **Note:** This function merges passed data with existing values
        withCertManagerIssuerRefMixin(certManagerIssuerRef): { hubble+: { tls+: { auto+: { certManagerIssuerRef+: certManagerIssuerRef } } } },
        withCertValidityDuration(certValidityDuration): { hubble+: { tls+: { auto+: { certValidityDuration: certValidityDuration } } } },
        withEnabled(enabled): { hubble+: { tls+: { auto+: { enabled: enabled } } } },
        withMethod(method): { hubble+: { tls+: { auto+: { method: method } } } },
        withPrivateKey(privateKey): { hubble+: { tls+: { auto+: { privateKey: privateKey } } } },
        // **Note:** This function merges passed data with existing values
        withPrivateKeyMixin(privateKey): { hubble+: { tls+: { auto+: { privateKey+: privateKey } } } },
        withSchedule(schedule): { hubble+: { tls+: { auto+: { schedule: schedule } } } },
        withSubject(subject): { hubble+: { tls+: { auto+: { subject: subject } } } },
        // **Note:** This function merges passed data with existing values
        withSubjectMixin(subject): { hubble+: { tls+: { auto+: { subject+: subject } } } },
      },
      server: {
        // Transforms each element using the function f.
        mapExtraDnsNames(f): { hubble+: { tls+: { server+: { extraDnsNames: std.map(f, super.extraDnsNames) } } } },
        // Transforms each element using the function f.
        mapExtraIpAddresses(f): { hubble+: { tls+: { server+: { extraIpAddresses: std.map(f, super.extraIpAddresses) } } } },
        withCert(cert): { hubble+: { tls+: { server+: { cert: cert } } } },
        withExistingSecret(existingSecret): { hubble+: { tls+: { server+: { existingSecret: existingSecret } } } },
        withExtraDnsNames(extraDnsNames): { hubble+: { tls+: { server+: { extraDnsNames: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraDnsNamesMixin(extraDnsNames): { hubble+: { tls+: { server+: { extraDnsNames+: if std.isArray(v=extraDnsNames) then extraDnsNames else [extraDnsNames] } } } },
        withExtraIpAddresses(extraIpAddresses): { hubble+: { tls+: { server+: { extraIpAddresses: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraIpAddressesMixin(extraIpAddresses): { hubble+: { tls+: { server+: { extraIpAddresses+: if std.isArray(v=extraIpAddresses) then extraIpAddresses else [extraIpAddresses] } } } },
        withKey(key): { hubble+: { tls+: { server+: { key: key } } } },
      },
      withAuto(auto): { hubble+: { tls+: { auto: auto } } },
      // **Note:** This function merges passed data with existing values
      withAutoMixin(auto): { hubble+: { tls+: { auto+: auto } } },
      withEnabled(enabled): { hubble+: { tls+: { enabled: enabled } } },
      withServer(server): { hubble+: { tls+: { server: server } } },
      // **Note:** This function merges passed data with existing values
      withServerMixin(server): { hubble+: { tls+: { server+: server } } },
    },
    ui: {
      backend: {
        image: {
          withDigest(digest): { hubble+: { ui+: { backend+: { image+: { digest: digest } } } } },
          withOverride(override): { hubble+: { ui+: { backend+: { image+: { override: override } } } } },
          withPullPolicy(pullPolicy): { hubble+: { ui+: { backend+: { image+: { pullPolicy: pullPolicy } } } } },
          withRepository(repository): { hubble+: { ui+: { backend+: { image+: { repository: repository } } } } },
          withTag(tag): { hubble+: { ui+: { backend+: { image+: { tag: tag } } } } },
          withUseDigest(useDigest): { hubble+: { ui+: { backend+: { image+: { useDigest: useDigest } } } } },
        },
        // Transforms each element using the function f.
        mapExtraEnv(f): { hubble+: { ui+: { backend+: { extraEnv: std.map(f, super.extraEnv) } } } },
        // Transforms each element using the function f.
        mapExtraVolumeMounts(f): { hubble+: { ui+: { backend+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } } },
        // Transforms each element using the function f.
        mapExtraVolumes(f): { hubble+: { ui+: { backend+: { extraVolumes: std.map(f, super.extraVolumes) } } } },
        securityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { hubble+: { ui+: { backend+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { hubble+: { ui+: { backend+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { hubble+: { ui+: { backend+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hubble+: { ui+: { backend+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { hubble+: { ui+: { backend+: { securityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { hubble+: { ui+: { backend+: { securityContext+: { capabilities+: capabilities } } } } },
        },
        withExtraEnv(extraEnv): { hubble+: { ui+: { backend+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraEnvMixin(extraEnv): { hubble+: { ui+: { backend+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        withExtraVolumeMounts(extraVolumeMounts): { hubble+: { ui+: { backend+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumeMountsMixin(extraVolumeMounts): { hubble+: { ui+: { backend+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        withExtraVolumes(extraVolumes): { hubble+: { ui+: { backend+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumesMixin(extraVolumes): { hubble+: { ui+: { backend+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        withImage(image): { hubble+: { ui+: { backend+: { image: image } } } },
        // **Note:** This function merges passed data with existing values
        withImageMixin(image): { hubble+: { ui+: { backend+: { image+: image } } } },
        withResources(resources): { hubble+: { ui+: { backend+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { hubble+: { ui+: { backend+: { resources+: resources } } } },
        withSecurityContext(securityContext): { hubble+: { ui+: { backend+: { securityContext: securityContext } } } },
        // **Note:** This function merges passed data with existing values
        withSecurityContextMixin(securityContext): { hubble+: { ui+: { backend+: { securityContext+: securityContext } } } },
      },
      frontend: {
        image: {
          withDigest(digest): { hubble+: { ui+: { frontend+: { image+: { digest: digest } } } } },
          withOverride(override): { hubble+: { ui+: { frontend+: { image+: { override: override } } } } },
          withPullPolicy(pullPolicy): { hubble+: { ui+: { frontend+: { image+: { pullPolicy: pullPolicy } } } } },
          withRepository(repository): { hubble+: { ui+: { frontend+: { image+: { repository: repository } } } } },
          withTag(tag): { hubble+: { ui+: { frontend+: { image+: { tag: tag } } } } },
          withUseDigest(useDigest): { hubble+: { ui+: { frontend+: { image+: { useDigest: useDigest } } } } },
        },
        // Transforms each element using the function f.
        mapExtraEnv(f): { hubble+: { ui+: { frontend+: { extraEnv: std.map(f, super.extraEnv) } } } },
        // Transforms each element using the function f.
        mapExtraVolumeMounts(f): { hubble+: { ui+: { frontend+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } } },
        // Transforms each element using the function f.
        mapExtraVolumes(f): { hubble+: { ui+: { frontend+: { extraVolumes: std.map(f, super.extraVolumes) } } } },
        securityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { hubble+: { ui+: { frontend+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { hubble+: { ui+: { frontend+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { hubble+: { ui+: { frontend+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hubble+: { ui+: { frontend+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { hubble+: { ui+: { frontend+: { securityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { hubble+: { ui+: { frontend+: { securityContext+: { capabilities+: capabilities } } } } },
        },
        server: {
          ipv6: {
            withEnabled(enabled): { hubble+: { ui+: { frontend+: { server+: { ipv6+: { enabled: enabled } } } } } },
          },
          withIpv6(ipv6): { hubble+: { ui+: { frontend+: { server+: { ipv6: ipv6 } } } } },
          // **Note:** This function merges passed data with existing values
          withIpv6Mixin(ipv6): { hubble+: { ui+: { frontend+: { server+: { ipv6+: ipv6 } } } } },
        },
        withExtraEnv(extraEnv): { hubble+: { ui+: { frontend+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraEnvMixin(extraEnv): { hubble+: { ui+: { frontend+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } },
        withExtraVolumeMounts(extraVolumeMounts): { hubble+: { ui+: { frontend+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumeMountsMixin(extraVolumeMounts): { hubble+: { ui+: { frontend+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } } },
        withExtraVolumes(extraVolumes): { hubble+: { ui+: { frontend+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        // **Note:** This function appends passed data to existing values
        withExtraVolumesMixin(extraVolumes): { hubble+: { ui+: { frontend+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } } },
        withImage(image): { hubble+: { ui+: { frontend+: { image: image } } } },
        // **Note:** This function merges passed data with existing values
        withImageMixin(image): { hubble+: { ui+: { frontend+: { image+: image } } } },
        withResources(resources): { hubble+: { ui+: { frontend+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { hubble+: { ui+: { frontend+: { resources+: resources } } } },
        withSecurityContext(securityContext): { hubble+: { ui+: { frontend+: { securityContext: securityContext } } } },
        // **Note:** This function merges passed data with existing values
        withSecurityContextMixin(securityContext): { hubble+: { ui+: { frontend+: { securityContext+: securityContext } } } },
        withServer(server): { hubble+: { ui+: { frontend+: { server: server } } } },
        // **Note:** This function merges passed data with existing values
        withServerMixin(server): { hubble+: { ui+: { frontend+: { server+: server } } } },
      },
      ingress: {
        // Transforms each element using the function f.
        mapHosts(f): { hubble+: { ui+: { ingress+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { hubble+: { ui+: { ingress+: { tls: std.map(f, super.tls) } } } },
        withAnnotations(annotations): { hubble+: { ui+: { ingress+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { hubble+: { ui+: { ingress+: { annotations+: annotations } } } },
        withClassName(className): { hubble+: { ui+: { ingress+: { className: className } } } },
        withEnabled(enabled): { hubble+: { ui+: { ingress+: { enabled: enabled } } } },
        withHosts(hosts): { hubble+: { ui+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { hubble+: { ui+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        withLabels(labels): { hubble+: { ui+: { ingress+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { hubble+: { ui+: { ingress+: { labels+: labels } } } },
        withTls(tls): { hubble+: { ui+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { hubble+: { ui+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      // Transforms each element using the function f.
      mapTolerations(f): { hubble+: { ui+: { tolerations: std.map(f, super.tolerations) } } },
      // Transforms each element using the function f.
      mapTopologySpreadConstraints(f): { hubble+: { ui+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } } },
      nodeSelector: {
        withKubernetesIoOs(kubernetesIoOs): { hubble+: { ui+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } } },
      },
      podDisruptionBudget: {
        withEnabled(enabled): { hubble+: { ui+: { podDisruptionBudget+: { enabled: enabled } } } },
        withMaxUnavailable(maxUnavailable): { hubble+: { ui+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } } },
        withMinAvailable(minAvailable): { hubble+: { ui+: { podDisruptionBudget+: { minAvailable: minAvailable } } } },
        withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { hubble+: { ui+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } } },
      },
      securityContext: {
        seccompProfile: {
          withType(type): { hubble+: { ui+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        withFsGroup(fsGroup): { hubble+: { ui+: { securityContext+: { fsGroup: fsGroup } } } },
        withRunAsGroup(runAsGroup): { hubble+: { ui+: { securityContext+: { runAsGroup: runAsGroup } } } },
        withRunAsNonRoot(runAsNonRoot): { hubble+: { ui+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withRunAsUser(runAsUser): { hubble+: { ui+: { securityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { hubble+: { ui+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { hubble+: { ui+: { securityContext+: { seccompProfile+: seccompProfile } } } },
      },
      service: {
        withAnnotations(annotations): { hubble+: { ui+: { service+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { hubble+: { ui+: { service+: { annotations+: annotations } } } },
        withLabels(labels): { hubble+: { ui+: { service+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { hubble+: { ui+: { service+: { labels+: labels } } } },
        withNodePort(nodePort): { hubble+: { ui+: { service+: { nodePort: nodePort } } } },
        withType(type): { hubble+: { ui+: { service+: { type: type } } } },
      },
      standalone: {
        tls: {
          withCertsVolume(certsVolume): { hubble+: { ui+: { standalone+: { tls+: { certsVolume: certsVolume } } } } },
          // **Note:** This function merges passed data with existing values
          withCertsVolumeMixin(certsVolume): { hubble+: { ui+: { standalone+: { tls+: { certsVolume+: certsVolume } } } } },
        },
        withEnabled(enabled): { hubble+: { ui+: { standalone+: { enabled: enabled } } } },
        withTls(tls): { hubble+: { ui+: { standalone+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { hubble+: { ui+: { standalone+: { tls+: tls } } } },
      },
      tls: {
        client: {
          withCert(cert): { hubble+: { ui+: { tls+: { client+: { cert: cert } } } } },
          withExistingSecret(existingSecret): { hubble+: { ui+: { tls+: { client+: { existingSecret: existingSecret } } } } },
          withKey(key): { hubble+: { ui+: { tls+: { client+: { key: key } } } } },
        },
        withClient(client): { hubble+: { ui+: { tls+: { client: client } } } },
        // **Note:** This function merges passed data with existing values
        withClientMixin(client): { hubble+: { ui+: { tls+: { client+: client } } } },
      },
      updateStrategy: {
        rollingUpdate: {
          withMaxUnavailable(maxUnavailable): { hubble+: { ui+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } } },
        },
        withRollingUpdate(rollingUpdate): { hubble+: { ui+: { updateStrategy+: { rollingUpdate: rollingUpdate } } } },
        // **Note:** This function merges passed data with existing values
        withRollingUpdateMixin(rollingUpdate): { hubble+: { ui+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } } },
        withType(type): { hubble+: { ui+: { updateStrategy+: { type: type } } } },
      },
      withAffinity(affinity): { hubble+: { ui+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { hubble+: { ui+: { affinity+: affinity } } },
      withAnnotations(annotations): { hubble+: { ui+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { hubble+: { ui+: { annotations+: annotations } } },
      withBackend(backend): { hubble+: { ui+: { backend: backend } } },
      // **Note:** This function merges passed data with existing values
      withBackendMixin(backend): { hubble+: { ui+: { backend+: backend } } },
      withBaseUrl(baseUrl): { hubble+: { ui+: { baseUrl: baseUrl } } },
      withEnabled(enabled): { hubble+: { ui+: { enabled: enabled } } },
      withFrontend(frontend): { hubble+: { ui+: { frontend: frontend } } },
      // **Note:** This function merges passed data with existing values
      withFrontendMixin(frontend): { hubble+: { ui+: { frontend+: frontend } } },
      withIngress(ingress): { hubble+: { ui+: { ingress: ingress } } },
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { hubble+: { ui+: { ingress+: ingress } } },
      withLabels(labels): { hubble+: { ui+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { hubble+: { ui+: { labels+: labels } } },
      withNodeSelector(nodeSelector): { hubble+: { ui+: { nodeSelector: nodeSelector } } },
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { hubble+: { ui+: { nodeSelector+: nodeSelector } } },
      withPodAnnotations(podAnnotations): { hubble+: { ui+: { podAnnotations: podAnnotations } } },
      // **Note:** This function merges passed data with existing values
      withPodAnnotationsMixin(podAnnotations): { hubble+: { ui+: { podAnnotations+: podAnnotations } } },
      withPodDisruptionBudget(podDisruptionBudget): { hubble+: { ui+: { podDisruptionBudget: podDisruptionBudget } } },
      // **Note:** This function merges passed data with existing values
      withPodDisruptionBudgetMixin(podDisruptionBudget): { hubble+: { ui+: { podDisruptionBudget+: podDisruptionBudget } } },
      withPodLabels(podLabels): { hubble+: { ui+: { podLabels: podLabels } } },
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { hubble+: { ui+: { podLabels+: podLabels } } },
      withPriorityClassName(priorityClassName): { hubble+: { ui+: { priorityClassName: priorityClassName } } },
      withReplicas(replicas): { hubble+: { ui+: { replicas: replicas } } },
      withRollOutPods(rollOutPods): { hubble+: { ui+: { rollOutPods: rollOutPods } } },
      withSecurityContext(securityContext): { hubble+: { ui+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { hubble+: { ui+: { securityContext+: securityContext } } },
      withService(service): { hubble+: { ui+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { hubble+: { ui+: { service+: service } } },
      withStandalone(standalone): { hubble+: { ui+: { standalone: standalone } } },
      // **Note:** This function merges passed data with existing values
      withStandaloneMixin(standalone): { hubble+: { ui+: { standalone+: standalone } } },
      withTls(tls): { hubble+: { ui+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { hubble+: { ui+: { tls+: tls } } },
      withTmpVolume(tmpVolume): { hubble+: { ui+: { tmpVolume: tmpVolume } } },
      // **Note:** This function merges passed data with existing values
      withTmpVolumeMixin(tmpVolume): { hubble+: { ui+: { tmpVolume+: tmpVolume } } },
      withTolerations(tolerations): { hubble+: { ui+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { hubble+: { ui+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      withTopologySpreadConstraints(topologySpreadConstraints): { hubble+: { ui+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      // **Note:** This function appends passed data to existing values
      withTopologySpreadConstraintsMixin(topologySpreadConstraints): { hubble+: { ui+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      withUpdateStrategy(updateStrategy): { hubble+: { ui+: { updateStrategy: updateStrategy } } },
      // **Note:** This function merges passed data with existing values
      withUpdateStrategyMixin(updateStrategy): { hubble+: { ui+: { updateStrategy+: updateStrategy } } },
    },
    withAnnotations(annotations): { hubble+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { hubble+: { annotations+: annotations } },
    withDropEventEmitter(dropEventEmitter): { hubble+: { dropEventEmitter: dropEventEmitter } },
    // **Note:** This function merges passed data with existing values
    withDropEventEmitterMixin(dropEventEmitter): { hubble+: { dropEventEmitter+: dropEventEmitter } },
    withEnabled(enabled): { hubble+: { enabled: enabled } },
    withExport(export): { hubble+: { export: export } },
    // **Note:** This function merges passed data with existing values
    withExportMixin(export): { hubble+: { export+: export } },
    withHostUsers(hostUsers): { hubble+: { hostUsers: hostUsers } },
    withListenAddress(listenAddress): { hubble+: { listenAddress: listenAddress } },
    withMetrics(metrics): { hubble+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { hubble+: { metrics+: metrics } },
    withNetworkPolicyCorrelation(networkPolicyCorrelation): { hubble+: { networkPolicyCorrelation: networkPolicyCorrelation } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyCorrelationMixin(networkPolicyCorrelation): { hubble+: { networkPolicyCorrelation+: networkPolicyCorrelation } },
    withPeerService(peerService): { hubble+: { peerService: peerService } },
    // **Note:** This function merges passed data with existing values
    withPeerServiceMixin(peerService): { hubble+: { peerService+: peerService } },
    withPreferIpv6(preferIpv6): { hubble+: { preferIpv6: preferIpv6 } },
    withRedact(redact): { hubble+: { redact: redact } },
    // **Note:** This function merges passed data with existing values
    withRedactMixin(redact): { hubble+: { redact+: redact } },
    withRelay(relay): { hubble+: { relay: relay } },
    // **Note:** This function merges passed data with existing values
    withRelayMixin(relay): { hubble+: { relay+: relay } },
    withSkipUnknownCGroupIDs(skipUnknownCGroupIDs): { hubble+: { skipUnknownCGroupIDs: skipUnknownCGroupIDs } },
    withSocketPath(socketPath): { hubble+: { socketPath: socketPath } },
    withTls(tls): { hubble+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { hubble+: { tls+: tls } },
    withUi(ui): { hubble+: { ui: ui } },
    // **Note:** This function merges passed data with existing values
    withUiMixin(ui): { hubble+: { ui+: ui } },
  },
  image: {
    withDigest(digest): { image+: { digest: digest } },
    withOverride(override): { image+: { override: override } },
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    withRepository(repository): { image+: { repository: repository } },
    withTag(tag): { image+: { tag: tag } },
    withUseDigest(useDigest): { image+: { useDigest: useDigest } },
  },
  ingressController: {
    hostNetwork: {
      nodes: {
        withMatchLabels(matchLabels): { ingressController+: { hostNetwork+: { nodes+: { matchLabels: matchLabels } } } },
        // **Note:** This function merges passed data with existing values
        withMatchLabelsMixin(matchLabels): { ingressController+: { hostNetwork+: { nodes+: { matchLabels+: matchLabels } } } },
      },
      withEnabled(enabled): { ingressController+: { hostNetwork+: { enabled: enabled } } },
      withHttpPort(httpPort): { ingressController+: { hostNetwork+: { httpPort: httpPort } } },
      withHttpsPort(httpsPort): { ingressController+: { hostNetwork+: { httpsPort: httpsPort } } },
      withNodes(nodes): { ingressController+: { hostNetwork+: { nodes: nodes } } },
      // **Note:** This function merges passed data with existing values
      withNodesMixin(nodes): { ingressController+: { hostNetwork+: { nodes+: nodes } } },
      withSharedListenerPort(sharedListenerPort): { ingressController+: { hostNetwork+: { sharedListenerPort: sharedListenerPort } } },
      withTlsPassthroughPort(tlsPassthroughPort): { ingressController+: { hostNetwork+: { tlsPassthroughPort: tlsPassthroughPort } } },
    },
    // Transforms each element using the function f.
    mapIngressLBAnnotationPrefixes(f): { ingressController+: { ingressLBAnnotationPrefixes: std.map(f, super.ingressLBAnnotationPrefixes) } },
    secretsNamespace: {
      withCreate(create): { ingressController+: { secretsNamespace+: { create: create } } },
      withName(name): { ingressController+: { secretsNamespace+: { name: name } } },
      withSync(sync): { ingressController+: { secretsNamespace+: { sync: sync } } },
    },
    service: {
      withAllocateLoadBalancerNodePorts(allocateLoadBalancerNodePorts): { ingressController+: { service+: { allocateLoadBalancerNodePorts: allocateLoadBalancerNodePorts } } },
      withAnnotations(annotations): { ingressController+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ingressController+: { service+: { annotations+: annotations } } },
      withExternalTrafficPolicy(externalTrafficPolicy): { ingressController+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      withInsecureNodePort(insecureNodePort): { ingressController+: { service+: { insecureNodePort: insecureNodePort } } },
      withLabels(labels): { ingressController+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ingressController+: { service+: { labels+: labels } } },
      withLoadBalancerClass(loadBalancerClass): { ingressController+: { service+: { loadBalancerClass: loadBalancerClass } } },
      withLoadBalancerIP(loadBalancerIP): { ingressController+: { service+: { loadBalancerIP: loadBalancerIP } } },
      withName(name): { ingressController+: { service+: { name: name } } },
      withSecureNodePort(secureNodePort): { ingressController+: { service+: { secureNodePort: secureNodePort } } },
      withType(type): { ingressController+: { service+: { type: type } } },
    },
    withDefault(default): { ingressController+: { default: default } },
    withDefaultSecretName(defaultSecretName): { ingressController+: { defaultSecretName: defaultSecretName } },
    withDefaultSecretNamespace(defaultSecretNamespace): { ingressController+: { defaultSecretNamespace: defaultSecretNamespace } },
    withEnableProxyProtocol(enableProxyProtocol): { ingressController+: { enableProxyProtocol: enableProxyProtocol } },
    withEnabled(enabled): { ingressController+: { enabled: enabled } },
    withEnforceHttps(enforceHttps): { ingressController+: { enforceHttps: enforceHttps } },
    withHostNetwork(hostNetwork): { ingressController+: { hostNetwork: hostNetwork } },
    // **Note:** This function merges passed data with existing values
    withHostNetworkMixin(hostNetwork): { ingressController+: { hostNetwork+: hostNetwork } },
    withIngressLBAnnotationPrefixes(ingressLBAnnotationPrefixes): { ingressController+: { ingressLBAnnotationPrefixes: if std.isArray(v=ingressLBAnnotationPrefixes) then ingressLBAnnotationPrefixes else [ingressLBAnnotationPrefixes] } },
    // **Note:** This function appends passed data to existing values
    withIngressLBAnnotationPrefixesMixin(ingressLBAnnotationPrefixes): { ingressController+: { ingressLBAnnotationPrefixes+: if std.isArray(v=ingressLBAnnotationPrefixes) then ingressLBAnnotationPrefixes else [ingressLBAnnotationPrefixes] } },
    withLoadbalancerMode(loadbalancerMode): { ingressController+: { loadbalancerMode: loadbalancerMode } },
    withSecretsNamespace(secretsNamespace): { ingressController+: { secretsNamespace: secretsNamespace } },
    // **Note:** This function merges passed data with existing values
    withSecretsNamespaceMixin(secretsNamespace): { ingressController+: { secretsNamespace+: secretsNamespace } },
    withService(service): { ingressController+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ingressController+: { service+: service } },
    withUseRemoteAddress(useRemoteAddress): { ingressController+: { useRemoteAddress: useRemoteAddress } },
    withXffNumTrustedHops(xffNumTrustedHops): { ingressController+: { xffNumTrustedHops: xffNumTrustedHops } },
  },
  ipMasqAgent: {
    withEnabled(enabled): { ipMasqAgent+: { enabled: enabled } },
  },
  ipam: {
    nodeSpec: {
      // Transforms each element using the function f.
      mapIpamStaticIPTags(f): { ipam+: { nodeSpec+: { ipamStaticIPTags: std.map(f, super.ipamStaticIPTags) } } },
      withIpamMaxAllocate(ipamMaxAllocate): { ipam+: { nodeSpec+: { ipamMaxAllocate: ipamMaxAllocate } } },
      withIpamMinAllocate(ipamMinAllocate): { ipam+: { nodeSpec+: { ipamMinAllocate: ipamMinAllocate } } },
      withIpamPreAllocate(ipamPreAllocate): { ipam+: { nodeSpec+: { ipamPreAllocate: ipamPreAllocate } } },
      withIpamStaticIPTags(ipamStaticIPTags): { ipam+: { nodeSpec+: { ipamStaticIPTags: if std.isArray(v=ipamStaticIPTags) then ipamStaticIPTags else [ipamStaticIPTags] } } },
      // **Note:** This function appends passed data to existing values
      withIpamStaticIPTagsMixin(ipamStaticIPTags): { ipam+: { nodeSpec+: { ipamStaticIPTags+: if std.isArray(v=ipamStaticIPTags) then ipamStaticIPTags else [ipamStaticIPTags] } } },
    },
    operator: {
      // Transforms each element using the function f.
      mapClusterPoolIPv4PodCIDRList(f): { ipam+: { operator+: { clusterPoolIPv4PodCIDRList: std.map(f, super.clusterPoolIPv4PodCIDRList) } } },
      // Transforms each element using the function f.
      mapClusterPoolIPv6PodCIDRList(f): { ipam+: { operator+: { clusterPoolIPv6PodCIDRList: std.map(f, super.clusterPoolIPv6PodCIDRList) } } },
      withAutoCreateCiliumPodIPPools(autoCreateCiliumPodIPPools): { ipam+: { operator+: { autoCreateCiliumPodIPPools: autoCreateCiliumPodIPPools } } },
      // **Note:** This function merges passed data with existing values
      withAutoCreateCiliumPodIPPoolsMixin(autoCreateCiliumPodIPPools): { ipam+: { operator+: { autoCreateCiliumPodIPPools+: autoCreateCiliumPodIPPools } } },
      withClusterPoolIPv4MaskSize(clusterPoolIPv4MaskSize): { ipam+: { operator+: { clusterPoolIPv4MaskSize: clusterPoolIPv4MaskSize } } },
      withClusterPoolIPv4PodCIDRList(clusterPoolIPv4PodCIDRList): { ipam+: { operator+: { clusterPoolIPv4PodCIDRList: if std.isArray(v=clusterPoolIPv4PodCIDRList) then clusterPoolIPv4PodCIDRList else [clusterPoolIPv4PodCIDRList] } } },
      // **Note:** This function appends passed data to existing values
      withClusterPoolIPv4PodCIDRListMixin(clusterPoolIPv4PodCIDRList): { ipam+: { operator+: { clusterPoolIPv4PodCIDRList+: if std.isArray(v=clusterPoolIPv4PodCIDRList) then clusterPoolIPv4PodCIDRList else [clusterPoolIPv4PodCIDRList] } } },
      withClusterPoolIPv6MaskSize(clusterPoolIPv6MaskSize): { ipam+: { operator+: { clusterPoolIPv6MaskSize: clusterPoolIPv6MaskSize } } },
      withClusterPoolIPv6PodCIDRList(clusterPoolIPv6PodCIDRList): { ipam+: { operator+: { clusterPoolIPv6PodCIDRList: if std.isArray(v=clusterPoolIPv6PodCIDRList) then clusterPoolIPv6PodCIDRList else [clusterPoolIPv6PodCIDRList] } } },
      // **Note:** This function appends passed data to existing values
      withClusterPoolIPv6PodCIDRListMixin(clusterPoolIPv6PodCIDRList): { ipam+: { operator+: { clusterPoolIPv6PodCIDRList+: if std.isArray(v=clusterPoolIPv6PodCIDRList) then clusterPoolIPv6PodCIDRList else [clusterPoolIPv6PodCIDRList] } } },
      withExternalAPILimitBurstSize(externalAPILimitBurstSize): { ipam+: { operator+: { externalAPILimitBurstSize: externalAPILimitBurstSize } } },
      withExternalAPILimitQPS(externalAPILimitQPS): { ipam+: { operator+: { externalAPILimitQPS: externalAPILimitQPS } } },
    },
    withCiliumNodeUpdateRate(ciliumNodeUpdateRate): { ipam+: { ciliumNodeUpdateRate: ciliumNodeUpdateRate } },
    withInstallUplinkRoutesForDelegatedIPAM(installUplinkRoutesForDelegatedIPAM): { ipam+: { installUplinkRoutesForDelegatedIPAM: installUplinkRoutesForDelegatedIPAM } },
    withMode(mode): { ipam+: { mode: mode } },
    withMultiPoolPreAllocation(multiPoolPreAllocation): { ipam+: { multiPoolPreAllocation: multiPoolPreAllocation } },
    withNodeSpec(nodeSpec): { ipam+: { nodeSpec: nodeSpec } },
    // **Note:** This function merges passed data with existing values
    withNodeSpecMixin(nodeSpec): { ipam+: { nodeSpec+: nodeSpec } },
    withOperator(operator): { ipam+: { operator: operator } },
    // **Note:** This function merges passed data with existing values
    withOperatorMixin(operator): { ipam+: { operator+: operator } },
  },
  ipv4: {
    withEnabled(enabled): { ipv4+: { enabled: enabled } },
  },
  ipv6: {
    withEnabled(enabled): { ipv6+: { enabled: enabled } },
  },
  k8s: {
    withApiServerURLs(apiServerURLs): { k8s+: { apiServerURLs: apiServerURLs } },
    withRequireIPv4PodCIDR(requireIPv4PodCIDR): { k8s+: { requireIPv4PodCIDR: requireIPv4PodCIDR } },
    withRequireIPv6PodCIDR(requireIPv6PodCIDR): { k8s+: { requireIPv6PodCIDR: requireIPv6PodCIDR } },
  },
  k8sClientExponentialBackoff: {
    withBackoffBaseSeconds(backoffBaseSeconds): { k8sClientExponentialBackoff+: { backoffBaseSeconds: backoffBaseSeconds } },
    withBackoffMaxDurationSeconds(backoffMaxDurationSeconds): { k8sClientExponentialBackoff+: { backoffMaxDurationSeconds: backoffMaxDurationSeconds } },
    withEnabled(enabled): { k8sClientExponentialBackoff+: { enabled: enabled } },
  },
  k8sClientRateLimit: {
    operator: {
      withBurst(burst): { k8sClientRateLimit+: { operator+: { burst: burst } } },
      withQps(qps): { k8sClientRateLimit+: { operator+: { qps: qps } } },
    },
    withBurst(burst): { k8sClientRateLimit+: { burst: burst } },
    withOperator(operator): { k8sClientRateLimit+: { operator: operator } },
    // **Note:** This function merges passed data with existing values
    withOperatorMixin(operator): { k8sClientRateLimit+: { operator+: operator } },
    withQps(qps): { k8sClientRateLimit+: { qps: qps } },
  },
  k8sClusterNetworkPolicy: {
    withEnabled(enabled): { k8sClusterNetworkPolicy+: { enabled: enabled } },
  },
  k8sNetworkPolicy: {
    withEnabled(enabled): { k8sNetworkPolicy+: { enabled: enabled } },
  },
  k8sServiceHostRef: {
    withKey(key): { k8sServiceHostRef+: { key: key } },
    withName(name): { k8sServiceHostRef+: { name: name } },
  },
  l2NeighDiscovery: {
    withEnabled(enabled): { l2NeighDiscovery+: { enabled: enabled } },
  },
  l2announcements: {
    withEnabled(enabled): { l2announcements+: { enabled: enabled } },
  },
  l2podAnnouncements: {
    withEnabled(enabled): { l2podAnnouncements+: { enabled: enabled } },
    withInterfacePattern(interfacePattern): { l2podAnnouncements+: { interfacePattern: interfacePattern } },
  },
  livenessProbe: {
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    withRequireK8sConnectivity(requireK8sConnectivity): { livenessProbe+: { requireK8sConnectivity: requireK8sConnectivity } },
  },
  loadBalancer: {
    l7: {
      // Transforms each element using the function f.
      mapPorts(f): { loadBalancer+: { l7+: { ports: std.map(f, super.ports) } } },
      withAlgorithm(algorithm): { loadBalancer+: { l7+: { algorithm: algorithm } } },
      withBackend(backend): { loadBalancer+: { l7+: { backend: backend } } },
      withPorts(ports): { loadBalancer+: { l7+: { ports: if std.isArray(v=ports) then ports else [ports] } } },
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { loadBalancer+: { l7+: { ports+: if std.isArray(v=ports) then ports else [ports] } } },
    },
    withAcceleration(acceleration): { loadBalancer+: { acceleration: acceleration } },
    withL7(l7): { loadBalancer+: { l7: l7 } },
    // **Note:** This function merges passed data with existing values
    withL7Mixin(l7): { loadBalancer+: { l7+: l7 } },
    withServiceTopology(serviceTopology): { loadBalancer+: { serviceTopology: serviceTopology } },
  },
  localRedirectPolicies: {
    // Transforms each element using the function f.
    mapAddressMatcherCIDRs(f): { localRedirectPolicies+: { addressMatcherCIDRs: std.map(f, super.addressMatcherCIDRs) } },
    withAddressMatcherCIDRs(addressMatcherCIDRs): { localRedirectPolicies+: { addressMatcherCIDRs: if std.isArray(v=addressMatcherCIDRs) then addressMatcherCIDRs else [addressMatcherCIDRs] } },
    // **Note:** This function appends passed data to existing values
    withAddressMatcherCIDRsMixin(addressMatcherCIDRs): { localRedirectPolicies+: { addressMatcherCIDRs+: if std.isArray(v=addressMatcherCIDRs) then addressMatcherCIDRs else [addressMatcherCIDRs] } },
    withEnabled(enabled): { localRedirectPolicies+: { enabled: enabled } },
  },
  // Transforms each element using the function f.
  mapDevices(f): { devices: std.map(f, super.devices) },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEnv(f): { extraEnv: std.map(f, super.extraEnv) },
  // Transforms each element using the function f.
  mapExtraHostPathMounts(f): { extraHostPathMounts: std.map(f, super.extraHostPathMounts) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapPolicyCIDRMatchMode(f): { policyCIDRMatchMode: std.map(f, super.policyCIDRMatchMode) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  monitor: {
    withEnabled(enabled): { monitor+: { enabled: enabled } },
  },
  nat: {
    withMapStatsEntries(mapStatsEntries): { nat+: { mapStatsEntries: mapStatsEntries } },
    withMapStatsInterval(mapStatsInterval): { nat+: { mapStatsInterval: mapStatsInterval } },
  },
  nat46x64Gateway: {
    withEnabled(enabled): { nat46x64Gateway+: { enabled: enabled } },
  },
  nodeIPAM: {
    withEnabled(enabled): { nodeIPAM+: { enabled: enabled } },
  },
  nodePort: {
    // Transforms each element using the function f.
    mapAddresses(f): { nodePort+: { addresses: std.map(f, super.addresses) } },
    withAddresses(addresses): { nodePort+: { addresses: if std.isArray(v=addresses) then addresses else [addresses] } },
    // **Note:** This function appends passed data to existing values
    withAddressesMixin(addresses): { nodePort+: { addresses+: if std.isArray(v=addresses) then addresses else [addresses] } },
    withAutoProtectPortRange(autoProtectPortRange): { nodePort+: { autoProtectPortRange: autoProtectPortRange } },
    withBindProtection(bindProtection): { nodePort+: { bindProtection: bindProtection } },
    withEnableDynamicSourceLookup(enableDynamicSourceLookup): { nodePort+: { enableDynamicSourceLookup: enableDynamicSourceLookup } },
    withEnableHealthCheck(enableHealthCheck): { nodePort+: { enableHealthCheck: enableHealthCheck } },
    withEnableHealthCheckLoadBalancerIP(enableHealthCheckLoadBalancerIP): { nodePort+: { enableHealthCheckLoadBalancerIP: enableHealthCheckLoadBalancerIP } },
  },
  nodeSelector: {
    withKubernetesIoOs(kubernetesIoOs): { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } },
  },
  nodeinit: {
    image: {
      withDigest(digest): { nodeinit+: { image+: { digest: digest } } },
      withOverride(override): { nodeinit+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { nodeinit+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { nodeinit+: { image+: { repository: repository } } },
      withTag(tag): { nodeinit+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { nodeinit+: { image+: { useDigest: useDigest } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { nodeinit+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { nodeinit+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { nodeinit+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { nodeinit+: { tolerations: std.map(f, super.tolerations) } },
    nodeSelector: {
      withKubernetesIoOs(kubernetesIoOs): { nodeinit+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    podSecurityContext: {
      appArmorProfile: {
        withType(type): { nodeinit+: { podSecurityContext+: { appArmorProfile+: { type: type } } } },
      },
      withAppArmorProfile(appArmorProfile): { nodeinit+: { podSecurityContext+: { appArmorProfile: appArmorProfile } } },
      // **Note:** This function merges passed data with existing values
      withAppArmorProfileMixin(appArmorProfile): { nodeinit+: { podSecurityContext+: { appArmorProfile+: appArmorProfile } } },
    },
    prestop: {
      withPostScript(postScript): { nodeinit+: { prestop+: { postScript: postScript } } },
      withPreScript(preScript): { nodeinit+: { prestop+: { preScript: preScript } } },
    },
    resources: {
      requests: {
        withCpu(cpu): { nodeinit+: { resources+: { requests+: { cpu: cpu } } } },
        withMemory(memory): { nodeinit+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { nodeinit+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { nodeinit+: { resources+: { requests+: requests } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapAdd(f): { nodeinit+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } },
        withAdd(add): { nodeinit+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } },
        // **Note:** This function appends passed data to existing values
        withAddMixin(add): { nodeinit+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } },
      },
      seLinuxOptions: {
        withLevel(level): { nodeinit+: { securityContext+: { seLinuxOptions+: { level: level } } } },
        withType(type): { nodeinit+: { securityContext+: { seLinuxOptions+: { type: type } } } },
      },
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { nodeinit+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { nodeinit+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { nodeinit+: { securityContext+: { capabilities+: capabilities } } },
      withPrivileged(privileged): { nodeinit+: { securityContext+: { privileged: privileged } } },
      withSeLinuxOptions(seLinuxOptions): { nodeinit+: { securityContext+: { seLinuxOptions: seLinuxOptions } } },
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { nodeinit+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } },
    },
    startup: {
      withPostScript(postScript): { nodeinit+: { startup+: { postScript: postScript } } },
      withPreScript(preScript): { nodeinit+: { startup+: { preScript: preScript } } },
    },
    // Helpers to construct a single item of `tolerations`.
    tolerations: {
      withOperator(operator): { operator: operator },
    },
    updateStrategy: {
      withType(type): { nodeinit+: { updateStrategy+: { type: type } } },
    },
    withAffinity(affinity): { nodeinit+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { nodeinit+: { affinity+: affinity } },
    withAnnotations(annotations): { nodeinit+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { nodeinit+: { annotations+: annotations } },
    withBootstrapFile(bootstrapFile): { nodeinit+: { bootstrapFile: bootstrapFile } },
    withEnabled(enabled): { nodeinit+: { enabled: enabled } },
    withExtraEnv(extraEnv): { nodeinit+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { nodeinit+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraVolumeMounts(extraVolumeMounts): { nodeinit+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { nodeinit+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { nodeinit+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { nodeinit+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withImage(image): { nodeinit+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { nodeinit+: { image+: image } },
    withMinReadySeconds(minReadySeconds): { nodeinit+: { minReadySeconds: minReadySeconds } },
    withNodeSelector(nodeSelector): { nodeinit+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { nodeinit+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { nodeinit+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { nodeinit+: { podAnnotations+: podAnnotations } },
    withPodLabels(podLabels): { nodeinit+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { nodeinit+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { nodeinit+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { nodeinit+: { podSecurityContext+: podSecurityContext } },
    withPrestop(prestop): { nodeinit+: { prestop: prestop } },
    // **Note:** This function merges passed data with existing values
    withPrestopMixin(prestop): { nodeinit+: { prestop+: prestop } },
    withPriorityClassName(priorityClassName): { nodeinit+: { priorityClassName: priorityClassName } },
    withResources(resources): { nodeinit+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { nodeinit+: { resources+: resources } },
    withSecurityContext(securityContext): { nodeinit+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { nodeinit+: { securityContext+: securityContext } },
    withStartup(startup): { nodeinit+: { startup: startup } },
    // **Note:** This function merges passed data with existing values
    withStartupMixin(startup): { nodeinit+: { startup+: startup } },
    withTolerations(tolerations): { nodeinit+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { nodeinit+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withUpdateStrategy(updateStrategy): { nodeinit+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { nodeinit+: { updateStrategy+: updateStrategy } },
    withWaitForCloudInit(waitForCloudInit): { nodeinit+: { waitForCloudInit: waitForCloudInit } },
  },
  operator: {
    affinity: {
      podAntiAffinity: {
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { operator+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        requiredDuringSchedulingIgnoredDuringExecution: {
          labelSelector: {
            matchLabels: {
              withIoCiliumApp(ioCiliumApp): { labelSelector+: { matchLabels+: { 'io.cilium/app': ioCiliumApp } } },
            },
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { operator+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { operator+: { affinity+: { podAntiAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      withPodAntiAffinity(podAntiAffinity): { operator+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAntiAffinityMixin(podAntiAffinity): { operator+: { affinity+: { podAntiAffinity+: podAntiAffinity } } },
    },
    dashboards: {
      withAnnotations(annotations): { operator+: { dashboards+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { operator+: { dashboards+: { annotations+: annotations } } },
      withEnabled(enabled): { operator+: { dashboards+: { enabled: enabled } } },
      withLabel(label): { operator+: { dashboards+: { label: label } } },
      withLabelValue(labelValue): { operator+: { dashboards+: { labelValue: labelValue } } },
      withNamespace(namespace): { operator+: { dashboards+: { namespace: namespace } } },
    },
    image: {
      withAlibabacloudDigest(alibabacloudDigest): { operator+: { image+: { alibabacloudDigest: alibabacloudDigest } } },
      withAwsDigest(awsDigest): { operator+: { image+: { awsDigest: awsDigest } } },
      withAzureDigest(azureDigest): { operator+: { image+: { azureDigest: azureDigest } } },
      withGenericDigest(genericDigest): { operator+: { image+: { genericDigest: genericDigest } } },
      withOverride(override): { operator+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { operator+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { operator+: { image+: { repository: repository } } },
      withSuffix(suffix): { operator+: { image+: { suffix: suffix } } },
      withTag(tag): { operator+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { operator+: { image+: { useDigest: useDigest } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { operator+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { operator+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraHostPathMounts(f): { operator+: { extraHostPathMounts: std.map(f, super.extraHostPathMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { operator+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { operator+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { operator+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { operator+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeSelector: {
      withKubernetesIoOs(kubernetesIoOs): { operator+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    podDisruptionBudget: {
      withEnabled(enabled): { operator+: { podDisruptionBudget+: { enabled: enabled } } },
      withMaxUnavailable(maxUnavailable): { operator+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      withMinAvailable(minAvailable): { operator+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { operator+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    podSecurityContext: {
      seccompProfile: {
        withType(type): { operator+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      withSeccompProfile(seccompProfile): { operator+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { operator+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    pprof: {
      withAddress(address): { operator+: { pprof+: { address: address } } },
      withBlockProfileRate(blockProfileRate): { operator+: { pprof+: { blockProfileRate: blockProfileRate } } },
      withEnabled(enabled): { operator+: { pprof+: { enabled: enabled } } },
      withMutexProfileFraction(mutexProfileFraction): { operator+: { pprof+: { mutexProfileFraction: mutexProfileFraction } } },
      withPort(port): { operator+: { pprof+: { port: port } } },
    },
    prometheus: {
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { operator+: { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { operator+: { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        withAnnotations(annotations): { operator+: { prometheus+: { serviceMonitor+: { annotations: annotations } } } },
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { operator+: { prometheus+: { serviceMonitor+: { annotations+: annotations } } } },
        withEnabled(enabled): { operator+: { prometheus+: { serviceMonitor+: { enabled: enabled } } } },
        withInterval(interval): { operator+: { prometheus+: { serviceMonitor+: { interval: interval } } } },
        withJobLabel(jobLabel): { operator+: { prometheus+: { serviceMonitor+: { jobLabel: jobLabel } } } },
        withLabels(labels): { operator+: { prometheus+: { serviceMonitor+: { labels: labels } } } },
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { operator+: { prometheus+: { serviceMonitor+: { labels+: labels } } } },
        withMetricRelabelings(metricRelabelings): { operator+: { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { operator+: { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        withRelabelings(relabelings): { operator+: { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { operator+: { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        withScrapeTimeout(scrapeTimeout): { operator+: { prometheus+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
      },
      tls: {
        server: {
          mtls: {
            withEnabled(enabled): { operator+: { prometheus+: { tls+: { server+: { mtls+: { enabled: enabled } } } } } },
          },
          withExistingSecret(existingSecret): { operator+: { prometheus+: { tls+: { server+: { existingSecret: existingSecret } } } } },
          withMtls(mtls): { operator+: { prometheus+: { tls+: { server+: { mtls: mtls } } } } },
          // **Note:** This function merges passed data with existing values
          withMtlsMixin(mtls): { operator+: { prometheus+: { tls+: { server+: { mtls+: mtls } } } } },
        },
        withEnabled(enabled): { operator+: { prometheus+: { tls+: { enabled: enabled } } } },
        withServer(server): { operator+: { prometheus+: { tls+: { server: server } } } },
        // **Note:** This function merges passed data with existing values
        withServerMixin(server): { operator+: { prometheus+: { tls+: { server+: server } } } },
      },
      withEnabled(enabled): { operator+: { prometheus+: { enabled: enabled } } },
      withMetricsService(metricsService): { operator+: { prometheus+: { metricsService: metricsService } } },
      withPort(port): { operator+: { prometheus+: { port: port } } },
      withServiceMonitor(serviceMonitor): { operator+: { prometheus+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { operator+: { prometheus+: { serviceMonitor+: serviceMonitor } } },
      withTls(tls): { operator+: { prometheus+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { operator+: { prometheus+: { tls+: tls } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { operator+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { operator+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { operator+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { operator+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { operator+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { operator+: { securityContext+: { capabilities+: capabilities } } },
    },
    // Helpers to construct a single item of `tolerations`.
    tolerations: {
      withKey(key): { key: key },
      withOperator(operator): { operator: operator },
    },
    unmanagedPodWatcher: {
      withIntervalSeconds(intervalSeconds): { operator+: { unmanagedPodWatcher+: { intervalSeconds: intervalSeconds } } },
      withRestart(restart): { operator+: { unmanagedPodWatcher+: { restart: restart } } },
      withSelector(selector): { operator+: { unmanagedPodWatcher+: { selector: selector } } },
    },
    updateStrategy: {
      rollingUpdate: {
        withMaxSurge(maxSurge): { operator+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        withMaxUnavailable(maxUnavailable): { operator+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { operator+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { operator+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      withType(type): { operator+: { updateStrategy+: { type: type } } },
    },
    withAffinity(affinity): { operator+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { operator+: { affinity+: affinity } },
    withAnnotations(annotations): { operator+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { operator+: { annotations+: annotations } },
    withDashboards(dashboards): { operator+: { dashboards: dashboards } },
    // **Note:** This function merges passed data with existing values
    withDashboardsMixin(dashboards): { operator+: { dashboards+: dashboards } },
    withDnsPolicy(dnsPolicy): { operator+: { dnsPolicy: dnsPolicy } },
    withEnabled(enabled): { operator+: { enabled: enabled } },
    withEndpointGCInterval(endpointGCInterval): { operator+: { endpointGCInterval: endpointGCInterval } },
    withExtraArgs(extraArgs): { operator+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { operator+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    withExtraEnv(extraEnv): { operator+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { operator+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraHostPathMounts(extraHostPathMounts): { operator+: { extraHostPathMounts: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraHostPathMountsMixin(extraHostPathMounts): { operator+: { extraHostPathMounts+: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] } },
    withExtraVolumeMounts(extraVolumeMounts): { operator+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { operator+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { operator+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { operator+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withHostNetwork(hostNetwork): { operator+: { hostNetwork: hostNetwork } },
    withHostUsers(hostUsers): { operator+: { hostUsers: hostUsers } },
    withIdentityGCInterval(identityGCInterval): { operator+: { identityGCInterval: identityGCInterval } },
    withIdentityHeartbeatTimeout(identityHeartbeatTimeout): { operator+: { identityHeartbeatTimeout: identityHeartbeatTimeout } },
    withImage(image): { operator+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { operator+: { image+: image } },
    withNodeGCInterval(nodeGCInterval): { operator+: { nodeGCInterval: nodeGCInterval } },
    withNodeSelector(nodeSelector): { operator+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { operator+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { operator+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { operator+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { operator+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { operator+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { operator+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { operator+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { operator+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { operator+: { podSecurityContext+: podSecurityContext } },
    withPprof(pprof): { operator+: { pprof: pprof } },
    // **Note:** This function merges passed data with existing values
    withPprofMixin(pprof): { operator+: { pprof+: pprof } },
    withPriorityClassName(priorityClassName): { operator+: { priorityClassName: priorityClassName } },
    withPrometheus(prometheus): { operator+: { prometheus: prometheus } },
    // **Note:** This function merges passed data with existing values
    withPrometheusMixin(prometheus): { operator+: { prometheus+: prometheus } },
    withRemoveNodeTaints(removeNodeTaints): { operator+: { removeNodeTaints: removeNodeTaints } },
    withReplicas(replicas): { operator+: { replicas: replicas } },
    withResources(resources): { operator+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { operator+: { resources+: resources } },
    withRollOutPods(rollOutPods): { operator+: { rollOutPods: rollOutPods } },
    withSecurityContext(securityContext): { operator+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { operator+: { securityContext+: securityContext } },
    withSetNodeNetworkStatus(setNodeNetworkStatus): { operator+: { setNodeNetworkStatus: setNodeNetworkStatus } },
    withSetNodeTaints(setNodeTaints): { operator+: { setNodeTaints: setNodeTaints } },
    withSkipCRDCreation(skipCRDCreation): { operator+: { skipCRDCreation: skipCRDCreation } },
    withTolerations(tolerations): { operator+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { operator+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withTopologySpreadConstraints(topologySpreadConstraints): { operator+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { operator+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUnmanagedPodWatcher(unmanagedPodWatcher): { operator+: { unmanagedPodWatcher: unmanagedPodWatcher } },
    // **Note:** This function merges passed data with existing values
    withUnmanagedPodWatcherMixin(unmanagedPodWatcher): { operator+: { unmanagedPodWatcher+: unmanagedPodWatcher } },
    withUpdateStrategy(updateStrategy): { operator+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { operator+: { updateStrategy+: updateStrategy } },
  },
  pmtuDiscovery: {
    withEnabled(enabled): { pmtuDiscovery+: { enabled: enabled } },
    withPacketizationLayerPMTUDMode(packetizationLayerPMTUDMode): { pmtuDiscovery+: { packetizationLayerPMTUDMode: packetizationLayerPMTUDMode } },
  },
  podSecurityContext: {
    appArmorProfile: {
      withType(type): { podSecurityContext+: { appArmorProfile+: { type: type } } },
    },
    seccompProfile: {
      withType(type): { podSecurityContext+: { seccompProfile+: { type: type } } },
    },
    withAppArmorProfile(appArmorProfile): { podSecurityContext+: { appArmorProfile: appArmorProfile } },
    // **Note:** This function merges passed data with existing values
    withAppArmorProfileMixin(appArmorProfile): { podSecurityContext+: { appArmorProfile+: appArmorProfile } },
    withSeccompProfile(seccompProfile): { podSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { podSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  pprof: {
    withAddress(address): { pprof+: { address: address } },
    withBlockProfileRate(blockProfileRate): { pprof+: { blockProfileRate: blockProfileRate } },
    withEnabled(enabled): { pprof+: { enabled: enabled } },
    withMutexProfileFraction(mutexProfileFraction): { pprof+: { mutexProfileFraction: mutexProfileFraction } },
    withPort(port): { pprof+: { port: port } },
  },
  preflight: {
    affinity: {
      podAffinity: {
        // Transforms each element using the function f.
        mapRequiredDuringSchedulingIgnoredDuringExecution(f): { preflight+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: std.map(f, super.requiredDuringSchedulingIgnoredDuringExecution) } } } },
        // Helpers to construct a single item of `requiredDuringSchedulingIgnoredDuringExecution`.
        requiredDuringSchedulingIgnoredDuringExecution: {
          labelSelector: {
            matchLabels: {
              withK8sApp(k8sApp): { labelSelector+: { matchLabels+: { 'k8s-app': k8sApp } } },
            },
            withMatchLabels(matchLabels): { labelSelector+: { matchLabels: matchLabels } },
            // **Note:** This function merges passed data with existing values
            withMatchLabelsMixin(matchLabels): { labelSelector+: { matchLabels+: matchLabels } },
          },
          withLabelSelector(labelSelector): { labelSelector: labelSelector },
          // **Note:** This function merges passed data with existing values
          withLabelSelectorMixin(labelSelector): { labelSelector+: labelSelector },
          withTopologyKey(topologyKey): { topologyKey: topologyKey },
        },
        withRequiredDuringSchedulingIgnoredDuringExecution(requiredDuringSchedulingIgnoredDuringExecution): { preflight+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
        // **Note:** This function appends passed data to existing values
        withRequiredDuringSchedulingIgnoredDuringExecutionMixin(requiredDuringSchedulingIgnoredDuringExecution): { preflight+: { affinity+: { podAffinity+: { requiredDuringSchedulingIgnoredDuringExecution+: if std.isArray(v=requiredDuringSchedulingIgnoredDuringExecution) then requiredDuringSchedulingIgnoredDuringExecution else [requiredDuringSchedulingIgnoredDuringExecution] } } } },
      },
      withPodAffinity(podAffinity): { preflight+: { affinity+: { podAffinity: podAffinity } } },
      // **Note:** This function merges passed data with existing values
      withPodAffinityMixin(podAffinity): { preflight+: { affinity+: { podAffinity+: podAffinity } } },
    },
    envoy: {
      image: {
        withDigest(digest): { preflight+: { envoy+: { image+: { digest: digest } } } },
        withOverride(override): { preflight+: { envoy+: { image+: { override: override } } } },
        withPullPolicy(pullPolicy): { preflight+: { envoy+: { image+: { pullPolicy: pullPolicy } } } },
        withRepository(repository): { preflight+: { envoy+: { image+: { repository: repository } } } },
        withTag(tag): { preflight+: { envoy+: { image+: { tag: tag } } } },
        withUseDigest(useDigest): { preflight+: { envoy+: { image+: { useDigest: useDigest } } } },
      },
      withImage(image): { preflight+: { envoy+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { preflight+: { envoy+: { image+: image } } },
    },
    image: {
      withDigest(digest): { preflight+: { image+: { digest: digest } } },
      withOverride(override): { preflight+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { preflight+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { preflight+: { image+: { repository: repository } } },
      withTag(tag): { preflight+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { preflight+: { image+: { useDigest: useDigest } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { preflight+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { preflight+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { preflight+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { preflight+: { tolerations: std.map(f, super.tolerations) } },
    nodeSelector: {
      withKubernetesIoOs(kubernetesIoOs): { preflight+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    podDisruptionBudget: {
      withEnabled(enabled): { preflight+: { podDisruptionBudget+: { enabled: enabled } } },
      withMaxUnavailable(maxUnavailable): { preflight+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      withMinAvailable(minAvailable): { preflight+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { preflight+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      withInitialDelaySeconds(initialDelaySeconds): { preflight+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      withPeriodSeconds(periodSeconds): { preflight+: { readinessProbe+: { periodSeconds: periodSeconds } } },
    },
    securityContext: {
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { preflight+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
    },
    // Helpers to construct a single item of `tolerations`.
    tolerations: {
      withOperator(operator): { operator: operator },
    },
    updateStrategy: {
      withType(type): { preflight+: { updateStrategy+: { type: type } } },
    },
    withAffinity(affinity): { preflight+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { preflight+: { affinity+: affinity } },
    withAnnotations(annotations): { preflight+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { preflight+: { annotations+: annotations } },
    withEnabled(enabled): { preflight+: { enabled: enabled } },
    withEnvoy(envoy): { preflight+: { envoy: envoy } },
    // **Note:** This function merges passed data with existing values
    withEnvoyMixin(envoy): { preflight+: { envoy+: envoy } },
    withExtraEnv(extraEnv): { preflight+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { preflight+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withExtraVolumeMounts(extraVolumeMounts): { preflight+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { preflight+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { preflight+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { preflight+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withImage(image): { preflight+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { preflight+: { image+: image } },
    withNodeSelector(nodeSelector): { preflight+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { preflight+: { nodeSelector+: nodeSelector } },
    withPodAnnotations(podAnnotations): { preflight+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { preflight+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { preflight+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { preflight+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { preflight+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { preflight+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { preflight+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { preflight+: { podSecurityContext+: podSecurityContext } },
    withPriorityClassName(priorityClassName): { preflight+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { preflight+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { preflight+: { readinessProbe+: readinessProbe } },
    withResources(resources): { preflight+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { preflight+: { resources+: resources } },
    withSecurityContext(securityContext): { preflight+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { preflight+: { securityContext+: securityContext } },
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { preflight+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { preflight+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { preflight+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withUpdateStrategy(updateStrategy): { preflight+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { preflight+: { updateStrategy+: updateStrategy } },
    withValidateCNPs(validateCNPs): { preflight+: { validateCNPs: validateCNPs } },
  },
  prometheus: {
    // Transforms each element using the function f.
    mapControllerGroupMetrics(f): { prometheus+: { controllerGroupMetrics: std.map(f, super.controllerGroupMetrics) } },
    // Transforms each element using the function f.
    mapMetrics(f): { prometheus+: { metrics: std.map(f, super.metrics) } },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { prometheus+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { prometheus+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Helpers to construct a single item of `relabelings`.
      relabelings: {
        // Transforms each element using the function f.
        mapSourceLabels(f): { sourceLabels: std.map(f, super.sourceLabels) },
        withAction(action): { action: action },
        withReplacement(replacement): { replacement: replacement },
        withSourceLabels(sourceLabels): { sourceLabels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
        // **Note:** This function appends passed data to existing values
        withSourceLabelsMixin(sourceLabels): { sourceLabels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
        withTargetLabel(targetLabel): { targetLabel: targetLabel },
      },
      withAnnotations(annotations): { prometheus+: { serviceMonitor+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { serviceMonitor+: { annotations+: annotations } } },
      withEnabled(enabled): { prometheus+: { serviceMonitor+: { enabled: enabled } } },
      withInterval(interval): { prometheus+: { serviceMonitor+: { interval: interval } } },
      withJobLabel(jobLabel): { prometheus+: { serviceMonitor+: { jobLabel: jobLabel } } },
      withLabels(labels): { prometheus+: { serviceMonitor+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { serviceMonitor+: { labels+: labels } } },
      withMetricRelabelings(metricRelabelings): { prometheus+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { prometheus+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      withRelabelings(relabelings): { prometheus+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { prometheus+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      withScrapeTimeout(scrapeTimeout): { prometheus+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      withTrustCRDsExist(trustCRDsExist): { prometheus+: { serviceMonitor+: { trustCRDsExist: trustCRDsExist } } },
    },
    withControllerGroupMetrics(controllerGroupMetrics): { prometheus+: { controllerGroupMetrics: if std.isArray(v=controllerGroupMetrics) then controllerGroupMetrics else [controllerGroupMetrics] } },
    // **Note:** This function appends passed data to existing values
    withControllerGroupMetricsMixin(controllerGroupMetrics): { prometheus+: { controllerGroupMetrics+: if std.isArray(v=controllerGroupMetrics) then controllerGroupMetrics else [controllerGroupMetrics] } },
    withEnabled(enabled): { prometheus+: { enabled: enabled } },
    withMetrics(metrics): { prometheus+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } },
    // **Note:** This function appends passed data to existing values
    withMetricsMixin(metrics): { prometheus+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } },
    withMetricsService(metricsService): { prometheus+: { metricsService: metricsService } },
    withPort(port): { prometheus+: { port: port } },
    withServiceMonitor(serviceMonitor): { prometheus+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { prometheus+: { serviceMonitor+: serviceMonitor } },
  },
  rbac: {
    withCreate(create): { rbac+: { create: create } },
  },
  readinessProbe: {
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
  },
  resourceQuotas: {
    cilium: {
      hard: {
        withPods(pods): { resourceQuotas+: { cilium+: { hard+: { pods: pods } } } },
      },
      withHard(hard): { resourceQuotas+: { cilium+: { hard: hard } } },
      // **Note:** This function merges passed data with existing values
      withHardMixin(hard): { resourceQuotas+: { cilium+: { hard+: hard } } },
    },
    operator: {
      hard: {
        withPods(pods): { resourceQuotas+: { operator+: { hard+: { pods: pods } } } },
      },
      withHard(hard): { resourceQuotas+: { operator+: { hard: hard } } },
      // **Note:** This function merges passed data with existing values
      withHardMixin(hard): { resourceQuotas+: { operator+: { hard+: hard } } },
    },
    withCilium(cilium): { resourceQuotas+: { cilium: cilium } },
    // **Note:** This function merges passed data with existing values
    withCiliumMixin(cilium): { resourceQuotas+: { cilium+: cilium } },
    withEnabled(enabled): { resourceQuotas+: { enabled: enabled } },
    withOperator(operator): { resourceQuotas+: { operator: operator } },
    // **Note:** This function merges passed data with existing values
    withOperatorMixin(operator): { resourceQuotas+: { operator+: operator } },
  },
  scheduling: {
    // Allowed values: `"anti-affinity"`, `"kube-scheduler"`
    withMode(mode): { scheduling+: { mode: mode } },
  },
  sctp: {
    withEnabled(enabled): { sctp+: { enabled: enabled } },
  },
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapApplySysctlOverwrites(f): { securityContext+: { capabilities+: { applySysctlOverwrites: std.map(f, super.applySysctlOverwrites) } } },
      // Transforms each element using the function f.
      mapCiliumAgent(f): { securityContext+: { capabilities+: { ciliumAgent: std.map(f, super.ciliumAgent) } } },
      // Transforms each element using the function f.
      mapCleanCiliumState(f): { securityContext+: { capabilities+: { cleanCiliumState: std.map(f, super.cleanCiliumState) } } },
      // Transforms each element using the function f.
      mapMountCgroup(f): { securityContext+: { capabilities+: { mountCgroup: std.map(f, super.mountCgroup) } } },
      withApplySysctlOverwrites(applySysctlOverwrites): { securityContext+: { capabilities+: { applySysctlOverwrites: if std.isArray(v=applySysctlOverwrites) then applySysctlOverwrites else [applySysctlOverwrites] } } },
      // **Note:** This function appends passed data to existing values
      withApplySysctlOverwritesMixin(applySysctlOverwrites): { securityContext+: { capabilities+: { applySysctlOverwrites+: if std.isArray(v=applySysctlOverwrites) then applySysctlOverwrites else [applySysctlOverwrites] } } },
      withCiliumAgent(ciliumAgent): { securityContext+: { capabilities+: { ciliumAgent: if std.isArray(v=ciliumAgent) then ciliumAgent else [ciliumAgent] } } },
      // **Note:** This function appends passed data to existing values
      withCiliumAgentMixin(ciliumAgent): { securityContext+: { capabilities+: { ciliumAgent+: if std.isArray(v=ciliumAgent) then ciliumAgent else [ciliumAgent] } } },
      withCleanCiliumState(cleanCiliumState): { securityContext+: { capabilities+: { cleanCiliumState: if std.isArray(v=cleanCiliumState) then cleanCiliumState else [cleanCiliumState] } } },
      // **Note:** This function appends passed data to existing values
      withCleanCiliumStateMixin(cleanCiliumState): { securityContext+: { capabilities+: { cleanCiliumState+: if std.isArray(v=cleanCiliumState) then cleanCiliumState else [cleanCiliumState] } } },
      withMountCgroup(mountCgroup): { securityContext+: { capabilities+: { mountCgroup: if std.isArray(v=mountCgroup) then mountCgroup else [mountCgroup] } } },
      // **Note:** This function appends passed data to existing values
      withMountCgroupMixin(mountCgroup): { securityContext+: { capabilities+: { mountCgroup+: if std.isArray(v=mountCgroup) then mountCgroup else [mountCgroup] } } },
    },
    seLinuxOptions: {
      withLevel(level): { securityContext+: { seLinuxOptions+: { level: level } } },
      withType(type): { securityContext+: { seLinuxOptions+: { type: type } } },
    },
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    withPrivileged(privileged): { securityContext+: { privileged: privileged } },
    withSeLinuxOptions(seLinuxOptions): { securityContext+: { seLinuxOptions: seLinuxOptions } },
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { securityContext+: { seLinuxOptions+: seLinuxOptions } },
  },
  serviceAccounts: {
    cilium: {
      withAnnotations(annotations): { serviceAccounts+: { cilium+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { cilium+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { cilium+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { cilium+: { create: create } } },
      withName(name): { serviceAccounts+: { cilium+: { name: name } } },
    },
    clustermeshApiserver: {
      withAnnotations(annotations): { serviceAccounts+: { clustermeshApiserver+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { clustermeshApiserver+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { clustermeshApiserver+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { clustermeshApiserver+: { create: create } } },
      withName(name): { serviceAccounts+: { clustermeshApiserver+: { name: name } } },
    },
    clustermeshcertgen: {
      withAnnotations(annotations): { serviceAccounts+: { clustermeshcertgen+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { clustermeshcertgen+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { clustermeshcertgen+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { clustermeshcertgen+: { create: create } } },
      withName(name): { serviceAccounts+: { clustermeshcertgen+: { name: name } } },
    },
    corednsMCSAPI: {
      withAnnotations(annotations): { serviceAccounts+: { corednsMCSAPI+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { corednsMCSAPI+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { corednsMCSAPI+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { corednsMCSAPI+: { create: create } } },
      withName(name): { serviceAccounts+: { corednsMCSAPI+: { name: name } } },
    },
    envoy: {
      withAnnotations(annotations): { serviceAccounts+: { envoy+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { envoy+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { envoy+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { envoy+: { create: create } } },
      withName(name): { serviceAccounts+: { envoy+: { name: name } } },
    },
    hubblecertgen: {
      withAnnotations(annotations): { serviceAccounts+: { hubblecertgen+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { hubblecertgen+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { hubblecertgen+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { hubblecertgen+: { create: create } } },
      withName(name): { serviceAccounts+: { hubblecertgen+: { name: name } } },
    },
    nodeinit: {
      withAnnotations(annotations): { serviceAccounts+: { nodeinit+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { nodeinit+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { nodeinit+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { nodeinit+: { create: create } } },
      withEnabled(enabled): { serviceAccounts+: { nodeinit+: { enabled: enabled } } },
      withName(name): { serviceAccounts+: { nodeinit+: { name: name } } },
    },
    operator: {
      withAnnotations(annotations): { serviceAccounts+: { operator+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { operator+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { operator+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { operator+: { create: create } } },
      withName(name): { serviceAccounts+: { operator+: { name: name } } },
    },
    preflight: {
      withAnnotations(annotations): { serviceAccounts+: { preflight+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { preflight+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { preflight+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { preflight+: { create: create } } },
      withName(name): { serviceAccounts+: { preflight+: { name: name } } },
    },
    relay: {
      withAnnotations(annotations): { serviceAccounts+: { relay+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { relay+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { relay+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { relay+: { create: create } } },
      withName(name): { serviceAccounts+: { relay+: { name: name } } },
    },
    ui: {
      withAnnotations(annotations): { serviceAccounts+: { ui+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { ui+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { ui+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { ui+: { create: create } } },
      withName(name): { serviceAccounts+: { ui+: { name: name } } },
    },
    withCilium(cilium): { serviceAccounts+: { cilium: cilium } },
    // **Note:** This function merges passed data with existing values
    withCiliumMixin(cilium): { serviceAccounts+: { cilium+: cilium } },
    withClustermeshApiserver(clustermeshApiserver): { serviceAccounts+: { clustermeshApiserver: clustermeshApiserver } },
    // **Note:** This function merges passed data with existing values
    withClustermeshApiserverMixin(clustermeshApiserver): { serviceAccounts+: { clustermeshApiserver+: clustermeshApiserver } },
    withClustermeshcertgen(clustermeshcertgen): { serviceAccounts+: { clustermeshcertgen: clustermeshcertgen } },
    // **Note:** This function merges passed data with existing values
    withClustermeshcertgenMixin(clustermeshcertgen): { serviceAccounts+: { clustermeshcertgen+: clustermeshcertgen } },
    withCorednsMCSAPI(corednsMCSAPI): { serviceAccounts+: { corednsMCSAPI: corednsMCSAPI } },
    // **Note:** This function merges passed data with existing values
    withCorednsMCSAPIMixin(corednsMCSAPI): { serviceAccounts+: { corednsMCSAPI+: corednsMCSAPI } },
    withEnvoy(envoy): { serviceAccounts+: { envoy: envoy } },
    // **Note:** This function merges passed data with existing values
    withEnvoyMixin(envoy): { serviceAccounts+: { envoy+: envoy } },
    withHubblecertgen(hubblecertgen): { serviceAccounts+: { hubblecertgen: hubblecertgen } },
    // **Note:** This function merges passed data with existing values
    withHubblecertgenMixin(hubblecertgen): { serviceAccounts+: { hubblecertgen+: hubblecertgen } },
    withNodeinit(nodeinit): { serviceAccounts+: { nodeinit: nodeinit } },
    // **Note:** This function merges passed data with existing values
    withNodeinitMixin(nodeinit): { serviceAccounts+: { nodeinit+: nodeinit } },
    withOperator(operator): { serviceAccounts+: { operator: operator } },
    // **Note:** This function merges passed data with existing values
    withOperatorMixin(operator): { serviceAccounts+: { operator+: operator } },
    withPreflight(preflight): { serviceAccounts+: { preflight: preflight } },
    // **Note:** This function merges passed data with existing values
    withPreflightMixin(preflight): { serviceAccounts+: { preflight+: preflight } },
    withRelay(relay): { serviceAccounts+: { relay: relay } },
    // **Note:** This function merges passed data with existing values
    withRelayMixin(relay): { serviceAccounts+: { relay+: relay } },
    withUi(ui): { serviceAccounts+: { ui: ui } },
    // **Note:** This function merges passed data with existing values
    withUiMixin(ui): { serviceAccounts+: { ui+: ui } },
    withZtunnel(ztunnel): { serviceAccounts+: { ztunnel: ztunnel } },
    // **Note:** This function merges passed data with existing values
    withZtunnelMixin(ztunnel): { serviceAccounts+: { ztunnel+: ztunnel } },
    ztunnel: {
      withAnnotations(annotations): { serviceAccounts+: { ztunnel+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { serviceAccounts+: { ztunnel+: { annotations+: annotations } } },
      withAutomount(automount): { serviceAccounts+: { ztunnel+: { automount: automount } } },
      withCreate(create): { serviceAccounts+: { ztunnel+: { create: create } } },
      withName(name): { serviceAccounts+: { ztunnel+: { name: name } } },
    },
  },
  socketLB: {
    withEnabled(enabled): { socketLB+: { enabled: enabled } },
  },
  standaloneDnsProxy: {
    image: {
      withDigest(digest): { standaloneDnsProxy+: { image+: { digest: digest } } },
      withOverride(override): { standaloneDnsProxy+: { image+: { override: override } } },
      withPullPolicy(pullPolicy): { standaloneDnsProxy+: { image+: { pullPolicy: pullPolicy } } },
      withRepository(repository): { standaloneDnsProxy+: { image+: { repository: repository } } },
      withTag(tag): { standaloneDnsProxy+: { image+: { tag: tag } } },
      withUseDigest(useDigest): { standaloneDnsProxy+: { image+: { useDigest: useDigest } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { standaloneDnsProxy+: { tolerations: std.map(f, super.tolerations) } },
    nodeSelector: {
      withKubernetesIoOs(kubernetesIoOs): { standaloneDnsProxy+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    updateStrategy: {
      rollingUpdate: {
        withMaxSurge(maxSurge): { standaloneDnsProxy+: { updateStrategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        withMaxUnavailable(maxUnavailable): { standaloneDnsProxy+: { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { standaloneDnsProxy+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { standaloneDnsProxy+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      withType(type): { standaloneDnsProxy+: { updateStrategy+: { type: type } } },
    },
    withAnnotations(annotations): { standaloneDnsProxy+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { standaloneDnsProxy+: { annotations+: annotations } },
    withAutomountServiceAccountToken(automountServiceAccountToken): { standaloneDnsProxy+: { automountServiceAccountToken: automountServiceAccountToken } },
    withDebug(debug): { standaloneDnsProxy+: { debug: debug } },
    withEnabled(enabled): { standaloneDnsProxy+: { enabled: enabled } },
    withImage(image): { standaloneDnsProxy+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { standaloneDnsProxy+: { image+: image } },
    withMinReadySeconds(minReadySeconds): { standaloneDnsProxy+: { minReadySeconds: minReadySeconds } },
    withNodeSelector(nodeSelector): { standaloneDnsProxy+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { standaloneDnsProxy+: { nodeSelector+: nodeSelector } },
    withRollOutPods(rollOutPods): { standaloneDnsProxy+: { rollOutPods: rollOutPods } },
    withServerPort(serverPort): { standaloneDnsProxy+: { serverPort: serverPort } },
    withTolerations(tolerations): { standaloneDnsProxy+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { standaloneDnsProxy+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    withUpdateStrategy(updateStrategy): { standaloneDnsProxy+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { standaloneDnsProxy+: { updateStrategy+: updateStrategy } },
  },
  startupProbe: {
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
  },
  sysctlfix: {
    withEnabled(enabled): { sysctlfix+: { enabled: enabled } },
  },
  tls: {
    ca: {
      withCert(cert): { tls+: { ca+: { cert: cert } } },
      withCertValidityDuration(certValidityDuration): { tls+: { ca+: { certValidityDuration: certValidityDuration } } },
      withKey(key): { tls+: { ca+: { key: key } } },
    },
    caBundle: {
      withEnabled(enabled): { tls+: { caBundle+: { enabled: enabled } } },
      withKey(key): { tls+: { caBundle+: { key: key } } },
      withName(name): { tls+: { caBundle+: { name: name } } },
      withUseSecret(useSecret): { tls+: { caBundle+: { useSecret: useSecret } } },
    },
    secretSync: {
      withEnabled(enabled): { tls+: { secretSync+: { enabled: enabled } } },
    },
    secretsNamespace: {
      withCreate(create): { tls+: { secretsNamespace+: { create: create } } },
      withName(name): { tls+: { secretsNamespace+: { name: name } } },
    },
    withCa(ca): { tls+: { ca: ca } },
    withCaBundle(caBundle): { tls+: { caBundle: caBundle } },
    // **Note:** This function merges passed data with existing values
    withCaBundleMixin(caBundle): { tls+: { caBundle+: caBundle } },
    // **Note:** This function merges passed data with existing values
    withCaMixin(ca): { tls+: { ca+: ca } },
    withReadSecretsOnlyFromSecretsNamespace(readSecretsOnlyFromSecretsNamespace): { tls+: { readSecretsOnlyFromSecretsNamespace: readSecretsOnlyFromSecretsNamespace } },
    withSecretSync(secretSync): { tls+: { secretSync: secretSync } },
    // **Note:** This function merges passed data with existing values
    withSecretSyncMixin(secretSync): { tls+: { secretSync+: secretSync } },
    withSecretsBackend(secretsBackend): { tls+: { secretsBackend: secretsBackend } },
    withSecretsNamespace(secretsNamespace): { tls+: { secretsNamespace: secretsNamespace } },
    // **Note:** This function merges passed data with existing values
    withSecretsNamespaceMixin(secretsNamespace): { tls+: { secretsNamespace+: secretsNamespace } },
  },
  // Helpers to construct a single item of `tolerations`.
  tolerations: {
    withOperator(operator): { operator: operator },
  },
  updateStrategy: {
    rollingUpdate: {
      withMaxUnavailable(maxUnavailable): { updateStrategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { updateStrategy+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { updateStrategy+: { rollingUpdate+: rollingUpdate } },
    withType(type): { updateStrategy+: { type: type } },
  },
  vtep: {
    withCidr(cidr): { vtep+: { cidr: cidr } },
    withEnabled(enabled): { vtep+: { enabled: enabled } },
    withEndpoint(endpoint): { vtep+: { endpoint: endpoint } },
    withMac(mac): { vtep+: { mac: mac } },
    withMask(mask): { vtep+: { mask: mask } },
  },
  wellKnownIdentities: {
    withEnabled(enabled): { wellKnownIdentities+: { enabled: enabled } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAgent(agent): { agent: agent },
  withAgentNotReadyTaintKey(agentNotReadyTaintKey): { agentNotReadyTaintKey: agentNotReadyTaintKey },
  withAksbyocni(aksbyocni): { aksbyocni: aksbyocni },
  // **Note:** This function merges passed data with existing values
  withAksbyocniMixin(aksbyocni): { aksbyocni+: aksbyocni },
  withAlibabacloud(alibabacloud): { alibabacloud: alibabacloud },
  // **Note:** This function merges passed data with existing values
  withAlibabacloudMixin(alibabacloud): { alibabacloud+: alibabacloud },
  withAnnotateK8sNode(annotateK8sNode): { annotateK8sNode: annotateK8sNode },
  withAnnotations(annotations): { annotations: annotations },
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  withApiRateLimit(apiRateLimit): { apiRateLimit: apiRateLimit },
  withAuthentication(authentication): { authentication: authentication },
  // **Note:** This function merges passed data with existing values
  withAuthenticationMixin(authentication): { authentication+: authentication },
  withAutoDirectNodeRoutes(autoDirectNodeRoutes): { autoDirectNodeRoutes: autoDirectNodeRoutes },
  withAzure(azure): { azure: azure },
  // **Note:** This function merges passed data with existing values
  withAzureMixin(azure): { azure+: azure },
  withBandwidthManager(bandwidthManager): { bandwidthManager: bandwidthManager },
  // **Note:** This function merges passed data with existing values
  withBandwidthManagerMixin(bandwidthManager): { bandwidthManager+: bandwidthManager },
  withBgpControlPlane(bgpControlPlane): { bgpControlPlane: bgpControlPlane },
  // **Note:** This function merges passed data with existing values
  withBgpControlPlaneMixin(bgpControlPlane): { bgpControlPlane+: bgpControlPlane },
  withBpf(bpf): { bpf: bpf },
  withBpfClockProbe(bpfClockProbe): { bpfClockProbe: bpfClockProbe },
  // **Note:** This function merges passed data with existing values
  withBpfMixin(bpf): { bpf+: bpf },
  withCertgen(certgen): { certgen: certgen },
  // **Note:** This function merges passed data with existing values
  withCertgenMixin(certgen): { certgen+: certgen },
  withCgroup(cgroup): { cgroup: cgroup },
  // **Note:** This function merges passed data with existing values
  withCgroupMixin(cgroup): { cgroup+: cgroup },
  withCiliumEndpointSlice(ciliumEndpointSlice): { ciliumEndpointSlice: ciliumEndpointSlice },
  // **Note:** This function merges passed data with existing values
  withCiliumEndpointSliceMixin(ciliumEndpointSlice): { ciliumEndpointSlice+: ciliumEndpointSlice },
  withCleanBpfState(cleanBpfState): { cleanBpfState: cleanBpfState },
  withCleanState(cleanState): { cleanState: cleanState },
  withCluster(cluster): { cluster: cluster },
  // **Note:** This function merges passed data with existing values
  withClusterMixin(cluster): { cluster+: cluster },
  withClustermesh(clustermesh): { clustermesh: clustermesh },
  // **Note:** This function merges passed data with existing values
  withClustermeshMixin(clustermesh): { clustermesh+: clustermesh },
  withCni(cni): { cni: cni },
  // **Note:** This function merges passed data with existing values
  withCniMixin(cni): { cni+: cni },
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withConfigDriftDetection(configDriftDetection): { configDriftDetection: configDriftDetection },
  // **Note:** This function merges passed data with existing values
  withConfigDriftDetectionMixin(configDriftDetection): { configDriftDetection+: configDriftDetection },
  withConnectivityProbeFrequencyRatio(connectivityProbeFrequencyRatio): { connectivityProbeFrequencyRatio: connectivityProbeFrequencyRatio },
  withConntrackGCInterval(conntrackGCInterval): { conntrackGCInterval: conntrackGCInterval },
  withConntrackGCMaxInterval(conntrackGCMaxInterval): { conntrackGCMaxInterval: conntrackGCMaxInterval },
  withCrdWaitTimeout(crdWaitTimeout): { crdWaitTimeout: crdWaitTimeout },
  withDaemon(daemon): { daemon: daemon },
  // **Note:** This function merges passed data with existing values
  withDaemonMixin(daemon): { daemon+: daemon },
  withDashboards(dashboards): { dashboards: dashboards },
  // **Note:** This function merges passed data with existing values
  withDashboardsMixin(dashboards): { dashboards+: dashboards },
  withDatapathPlugins(datapathPlugins): { datapathPlugins: datapathPlugins },
  // **Note:** This function merges passed data with existing values
  withDatapathPluginsMixin(datapathPlugins): { datapathPlugins+: datapathPlugins },
  withDebug(debug): { debug: debug },
  // **Note:** This function merges passed data with existing values
  withDebugMixin(debug): { debug+: debug },
  withDefaultLBServiceIPAM(defaultLBServiceIPAM): { defaultLBServiceIPAM: defaultLBServiceIPAM },
  withDevices(devices): { devices: if std.isArray(v=devices) then devices else [devices] },
  // **Note:** This function appends passed data to existing values
  withDevicesMixin(devices): { devices+: if std.isArray(v=devices) then devices else [devices] },
  withDirectRoutingSkipUnreachable(directRoutingSkipUnreachable): { directRoutingSkipUnreachable: directRoutingSkipUnreachable },
  withDisableEndpointCRD(disableEndpointCRD): { disableEndpointCRD: disableEndpointCRD },
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  withDnsProxy(dnsProxy): { dnsProxy: dnsProxy },
  // **Note:** This function merges passed data with existing values
  withDnsProxyMixin(dnsProxy): { dnsProxy+: dnsProxy },
  withEgressGateway(egressGateway): { egressGateway: egressGateway },
  // **Note:** This function merges passed data with existing values
  withEgressGatewayMixin(egressGateway): { egressGateway+: egressGateway },
  withEnableCriticalPriorityClass(enableCriticalPriorityClass): { enableCriticalPriorityClass: enableCriticalPriorityClass },
  withEnableIPv4BIGTCP(enableIPv4BIGTCP): { enableIPv4BIGTCP: enableIPv4BIGTCP },
  withEnableIPv4Masquerade(enableIPv4Masquerade): { enableIPv4Masquerade: enableIPv4Masquerade },
  withEnableIPv6BIGTCP(enableIPv6BIGTCP): { enableIPv6BIGTCP: enableIPv6BIGTCP },
  withEnableIPv6Masquerade(enableIPv6Masquerade): { enableIPv6Masquerade: enableIPv6Masquerade },
  withEnableInternalTrafficPolicy(enableInternalTrafficPolicy): { enableInternalTrafficPolicy: enableInternalTrafficPolicy },
  withEnableLBIPAM(enableLBIPAM): { enableLBIPAM: enableLBIPAM },
  withEnableMasqueradeRouteSource(enableMasqueradeRouteSource): { enableMasqueradeRouteSource: enableMasqueradeRouteSource },
  withEnableNoServiceEndpointsRoutable(enableNoServiceEndpointsRoutable): { enableNoServiceEndpointsRoutable: enableNoServiceEndpointsRoutable },
  withEnableNonDefaultDenyPolicies(enableNonDefaultDenyPolicies): { enableNonDefaultDenyPolicies: enableNonDefaultDenyPolicies },
  withEnableXTSocketFallback(enableXTSocketFallback): { enableXTSocketFallback: enableXTSocketFallback },
  withEncryption(encryption): { encryption: encryption },
  // **Note:** This function merges passed data with existing values
  withEncryptionMixin(encryption): { encryption+: encryption },
  withEndpointHealthChecking(endpointHealthChecking): { endpointHealthChecking: endpointHealthChecking },
  // **Note:** This function merges passed data with existing values
  withEndpointHealthCheckingMixin(endpointHealthChecking): { endpointHealthChecking+: endpointHealthChecking },
  withEndpointLockdownOnMapOverflow(endpointLockdownOnMapOverflow): { endpointLockdownOnMapOverflow: endpointLockdownOnMapOverflow },
  withEndpointPolicyUpdateTimeoutDuration(endpointPolicyUpdateTimeoutDuration): { endpointPolicyUpdateTimeoutDuration: endpointPolicyUpdateTimeoutDuration },
  withEndpointRoutes(endpointRoutes): { endpointRoutes: endpointRoutes },
  // **Note:** This function merges passed data with existing values
  withEndpointRoutesMixin(endpointRoutes): { endpointRoutes+: endpointRoutes },
  withEni(eni): { eni: eni },
  // **Note:** This function merges passed data with existing values
  withEniMixin(eni): { eni+: eni },
  withEnvoy(envoy): { envoy: envoy },
  withEnvoyConfig(envoyConfig): { envoyConfig: envoyConfig },
  // **Note:** This function merges passed data with existing values
  withEnvoyConfigMixin(envoyConfig): { envoyConfig+: envoyConfig },
  // **Note:** This function merges passed data with existing values
  withEnvoyMixin(envoy): { envoy+: envoy },
  withEtcd(etcd): { etcd: etcd },
  // **Note:** This function merges passed data with existing values
  withEtcdMixin(etcd): { etcd+: etcd },
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  withExtraConfig(extraConfig): { extraConfig: extraConfig },
  // **Note:** This function merges passed data with existing values
  withExtraConfigMixin(extraConfig): { extraConfig+: extraConfig },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraEnv(extraEnv): { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  // **Note:** This function appends passed data to existing values
  withExtraEnvMixin(extraEnv): { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  withExtraHostPathMounts(extraHostPathMounts): { extraHostPathMounts: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraHostPathMountsMixin(extraHostPathMounts): { extraHostPathMounts+: if std.isArray(v=extraHostPathMounts) then extraHostPathMounts else [extraHostPathMounts] },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withForceDeviceDetection(forceDeviceDetection): { forceDeviceDetection: forceDeviceDetection },
  withGatewayAPI(gatewayAPI): { gatewayAPI: gatewayAPI },
  // **Note:** This function merges passed data with existing values
  withGatewayAPIMixin(gatewayAPI): { gatewayAPI+: gatewayAPI },
  withGke(gke): { gke: gke },
  // **Note:** This function merges passed data with existing values
  withGkeMixin(gke): { gke+: gke },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHealthCheckICMPFailureThreshold(healthCheckICMPFailureThreshold): { healthCheckICMPFailureThreshold: healthCheckICMPFailureThreshold },
  withHealthChecking(healthChecking): { healthChecking: healthChecking },
  withHealthPort(healthPort): { healthPort: healthPort },
  withHostFirewall(hostFirewall): { hostFirewall: hostFirewall },
  // **Note:** This function merges passed data with existing values
  withHostFirewallMixin(hostFirewall): { hostFirewall+: hostFirewall },
  withHubble(hubble): { hubble: hubble },
  // **Note:** This function merges passed data with existing values
  withHubbleMixin(hubble): { hubble+: hubble },
  withIdentityAllocationMode(identityAllocationMode): { identityAllocationMode: identityAllocationMode },
  withIdentityChangeGracePeriod(identityChangeGracePeriod): { identityChangeGracePeriod: identityChangeGracePeriod },
  // Allowed values: `"agent"`, `"operator"`, `"both"`
  withIdentityManagementMode(identityManagementMode): { identityManagementMode: identityManagementMode },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngressController(ingressController): { ingressController: ingressController },
  // **Note:** This function merges passed data with existing values
  withIngressControllerMixin(ingressController): { ingressController+: ingressController },
  withInitResources(initResources): { initResources: initResources },
  // **Note:** This function merges passed data with existing values
  withInitResourcesMixin(initResources): { initResources+: initResources },
  withInstallNoConntrackIptablesRules(installNoConntrackIptablesRules): { installNoConntrackIptablesRules: installNoConntrackIptablesRules },
  withIpMasqAgent(ipMasqAgent): { ipMasqAgent: ipMasqAgent },
  // **Note:** This function merges passed data with existing values
  withIpMasqAgentMixin(ipMasqAgent): { ipMasqAgent+: ipMasqAgent },
  withIpam(ipam): { ipam: ipam },
  // **Note:** This function merges passed data with existing values
  withIpamMixin(ipam): { ipam+: ipam },
  withIptablesRandomFully(iptablesRandomFully): { iptablesRandomFully: iptablesRandomFully },
  withIpv4(ipv4): { ipv4: ipv4 },
  // **Note:** This function merges passed data with existing values
  withIpv4Mixin(ipv4): { ipv4+: ipv4 },
  withIpv4NativeRoutingCIDR(ipv4NativeRoutingCIDR): { ipv4NativeRoutingCIDR: ipv4NativeRoutingCIDR },
  withIpv6(ipv6): { ipv6: ipv6 },
  // **Note:** This function merges passed data with existing values
  withIpv6Mixin(ipv6): { ipv6+: ipv6 },
  withIpv6NativeRoutingCIDR(ipv6NativeRoutingCIDR): { ipv6NativeRoutingCIDR: ipv6NativeRoutingCIDR },
  withK8s(k8s): { k8s: k8s },
  withK8sClientExponentialBackoff(k8sClientExponentialBackoff): { k8sClientExponentialBackoff: k8sClientExponentialBackoff },
  // **Note:** This function merges passed data with existing values
  withK8sClientExponentialBackoffMixin(k8sClientExponentialBackoff): { k8sClientExponentialBackoff+: k8sClientExponentialBackoff },
  withK8sClientRateLimit(k8sClientRateLimit): { k8sClientRateLimit: k8sClientRateLimit },
  // **Note:** This function merges passed data with existing values
  withK8sClientRateLimitMixin(k8sClientRateLimit): { k8sClientRateLimit+: k8sClientRateLimit },
  withK8sClusterNetworkPolicy(k8sClusterNetworkPolicy): { k8sClusterNetworkPolicy: k8sClusterNetworkPolicy },
  // **Note:** This function merges passed data with existing values
  withK8sClusterNetworkPolicyMixin(k8sClusterNetworkPolicy): { k8sClusterNetworkPolicy+: k8sClusterNetworkPolicy },
  // **Note:** This function merges passed data with existing values
  withK8sMixin(k8s): { k8s+: k8s },
  withK8sNetworkPolicy(k8sNetworkPolicy): { k8sNetworkPolicy: k8sNetworkPolicy },
  // **Note:** This function merges passed data with existing values
  withK8sNetworkPolicyMixin(k8sNetworkPolicy): { k8sNetworkPolicy+: k8sNetworkPolicy },
  withK8sServiceHost(k8sServiceHost): { k8sServiceHost: k8sServiceHost },
  withK8sServiceHostRef(k8sServiceHostRef): { k8sServiceHostRef: k8sServiceHostRef },
  // **Note:** This function merges passed data with existing values
  withK8sServiceHostRefMixin(k8sServiceHostRef): { k8sServiceHostRef+: k8sServiceHostRef },
  withK8sServiceLookupConfigMapName(k8sServiceLookupConfigMapName): { k8sServiceLookupConfigMapName: k8sServiceLookupConfigMapName },
  withK8sServiceLookupNamespace(k8sServiceLookupNamespace): { k8sServiceLookupNamespace: k8sServiceLookupNamespace },
  withK8sServicePort(k8sServicePort): { k8sServicePort: k8sServicePort },
  withKeepDeprecatedLabels(keepDeprecatedLabels): { keepDeprecatedLabels: keepDeprecatedLabels },
  withKeepDeprecatedProbes(keepDeprecatedProbes): { keepDeprecatedProbes: keepDeprecatedProbes },
  withKubeConfigPath(kubeConfigPath): { kubeConfigPath: kubeConfigPath },
  withKubeProxyReplacement(kubeProxyReplacement): { kubeProxyReplacement: kubeProxyReplacement },
  withKubeProxyReplacementHealthzBindAddr(kubeProxyReplacementHealthzBindAddr): { kubeProxyReplacementHealthzBindAddr: kubeProxyReplacementHealthzBindAddr },
  withL2NeighDiscovery(l2NeighDiscovery): { l2NeighDiscovery: l2NeighDiscovery },
  // **Note:** This function merges passed data with existing values
  withL2NeighDiscoveryMixin(l2NeighDiscovery): { l2NeighDiscovery+: l2NeighDiscovery },
  withL2announcements(l2announcements): { l2announcements: l2announcements },
  // **Note:** This function merges passed data with existing values
  withL2announcementsMixin(l2announcements): { l2announcements+: l2announcements },
  withL2podAnnouncements(l2podAnnouncements): { l2podAnnouncements: l2podAnnouncements },
  // **Note:** This function merges passed data with existing values
  withL2podAnnouncementsMixin(l2podAnnouncements): { l2podAnnouncements+: l2podAnnouncements },
  withL7Proxy(l7Proxy): { l7Proxy: l7Proxy },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withLoadBalancer(loadBalancer): { loadBalancer: loadBalancer },
  // **Note:** This function merges passed data with existing values
  withLoadBalancerMixin(loadBalancer): { loadBalancer+: loadBalancer },
  withLocalRedirectPolicies(localRedirectPolicies): { localRedirectPolicies: localRedirectPolicies },
  // **Note:** This function merges passed data with existing values
  withLocalRedirectPoliciesMixin(localRedirectPolicies): { localRedirectPolicies+: localRedirectPolicies },
  withLocalRedirectPolicy(localRedirectPolicy): { localRedirectPolicy: localRedirectPolicy },
  withLogSystemLoad(logSystemLoad): { logSystemLoad: logSystemLoad },
  withMTU(mtu): { MTU: mtu },
  withMaglev(maglev): { maglev: maglev },
  // **Note:** This function merges passed data with existing values
  withMaglevMixin(maglev): { maglev+: maglev },
  withMinReadySeconds(minReadySeconds): { minReadySeconds: minReadySeconds },
  withMonitor(monitor): { monitor: monitor },
  // **Note:** This function merges passed data with existing values
  withMonitorMixin(monitor): { monitor+: monitor },
  withName(name): { name: name },
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNat(nat): { nat: nat },
  withNat46x64Gateway(nat46x64Gateway): { nat46x64Gateway: nat46x64Gateway },
  // **Note:** This function merges passed data with existing values
  withNat46x64GatewayMixin(nat46x64Gateway): { nat46x64Gateway+: nat46x64Gateway },
  // **Note:** This function merges passed data with existing values
  withNatMixin(nat): { nat+: nat },
  withNativeRoutingCIDRFromClusterPool(nativeRoutingCIDRFromClusterPool): { nativeRoutingCIDRFromClusterPool: nativeRoutingCIDRFromClusterPool },
  withNodeIPAM(nodeIPAM): { nodeIPAM: nodeIPAM },
  // **Note:** This function merges passed data with existing values
  withNodeIPAMMixin(nodeIPAM): { nodeIPAM+: nodeIPAM },
  withNodePort(nodePort): { nodePort: nodePort },
  // **Note:** This function merges passed data with existing values
  withNodePortMixin(nodePort): { nodePort+: nodePort },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  withNodeSelectorLabels(nodeSelectorLabels): { nodeSelectorLabels: nodeSelectorLabels },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withNodeinit(nodeinit): { nodeinit: nodeinit },
  // **Note:** This function merges passed data with existing values
  withNodeinitMixin(nodeinit): { nodeinit+: nodeinit },
  withOperator(operator): { operator: operator },
  // **Note:** This function merges passed data with existing values
  withOperatorMixin(operator): { operator+: operator },
  withPmtuDiscovery(pmtuDiscovery): { pmtuDiscovery: pmtuDiscovery },
  // **Note:** This function merges passed data with existing values
  withPmtuDiscoveryMixin(pmtuDiscovery): { pmtuDiscovery+: pmtuDiscovery },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPolicyCIDRMatchMode(policyCIDRMatchMode): { policyCIDRMatchMode: if std.isArray(v=policyCIDRMatchMode) then policyCIDRMatchMode else [policyCIDRMatchMode] },
  // **Note:** This function appends passed data to existing values
  withPolicyCIDRMatchModeMixin(policyCIDRMatchMode): { policyCIDRMatchMode+: if std.isArray(v=policyCIDRMatchMode) then policyCIDRMatchMode else [policyCIDRMatchMode] },
  withPolicyDenyResponse(policyDenyResponse): { policyDenyResponse: policyDenyResponse },
  withPolicyEnforcementMode(policyEnforcementMode): { policyEnforcementMode: policyEnforcementMode },
  withPprof(pprof): { pprof: pprof },
  // **Note:** This function merges passed data with existing values
  withPprofMixin(pprof): { pprof+: pprof },
  withPreferIpv6(preferIpv6): { preferIpv6: preferIpv6 },
  withPreflight(preflight): { preflight: preflight },
  // **Note:** This function merges passed data with existing values
  withPreflightMixin(preflight): { preflight+: preflight },
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  withResourceQuotas(resourceQuotas): { resourceQuotas: resourceQuotas },
  // **Note:** This function merges passed data with existing values
  withResourceQuotasMixin(resourceQuotas): { resourceQuotas+: resourceQuotas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRollOutCiliumPods(rollOutCiliumPods): { rollOutCiliumPods: rollOutCiliumPods },
  withRoutingMode(routingMode): { routingMode: routingMode },
  withScheduling(scheduling): { scheduling: scheduling },
  // **Note:** This function merges passed data with existing values
  withSchedulingMixin(scheduling): { scheduling+: scheduling },
  withSctp(sctp): { sctp: sctp },
  // **Note:** This function merges passed data with existing values
  withSctpMixin(sctp): { sctp+: sctp },
  withSecretsNamespaceAnnotations(secretsNamespaceAnnotations): { secretsNamespaceAnnotations: secretsNamespaceAnnotations },
  // **Note:** This function merges passed data with existing values
  withSecretsNamespaceAnnotationsMixin(secretsNamespaceAnnotations): { secretsNamespaceAnnotations+: secretsNamespaceAnnotations },
  withSecretsNamespaceLabels(secretsNamespaceLabels): { secretsNamespaceLabels: secretsNamespaceLabels },
  // **Note:** This function merges passed data with existing values
  withSecretsNamespaceLabelsMixin(secretsNamespaceLabels): { secretsNamespaceLabels+: secretsNamespaceLabels },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withServiceAccounts(serviceAccounts): { serviceAccounts: serviceAccounts },
  // **Note:** This function merges passed data with existing values
  withServiceAccountsMixin(serviceAccounts): { serviceAccounts+: serviceAccounts },
  withServiceNoBackendResponse(serviceNoBackendResponse): { serviceNoBackendResponse: serviceNoBackendResponse },
  withSleepAfterInit(sleepAfterInit): { sleepAfterInit: sleepAfterInit },
  withSocketLB(socketLB): { socketLB: socketLB },
  // **Note:** This function merges passed data with existing values
  withSocketLBMixin(socketLB): { socketLB+: socketLB },
  withStandaloneDnsProxy(standaloneDnsProxy): { standaloneDnsProxy: standaloneDnsProxy },
  // **Note:** This function merges passed data with existing values
  withStandaloneDnsProxyMixin(standaloneDnsProxy): { standaloneDnsProxy+: standaloneDnsProxy },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withSynchronizeK8sNodes(synchronizeK8sNodes): { synchronizeK8sNodes: synchronizeK8sNodes },
  withSysctlfix(sysctlfix): { sysctlfix: sysctlfix },
  // **Note:** This function merges passed data with existing values
  withSysctlfixMixin(sysctlfix): { sysctlfix+: sysctlfix },
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withTmpVolume(tmpVolume): { tmpVolume: tmpVolume },
  // **Note:** This function merges passed data with existing values
  withTmpVolumeMixin(tmpVolume): { tmpVolume+: tmpVolume },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTunnelPort(tunnelPort): { tunnelPort: tunnelPort },
  withTunnelProtocol(tunnelProtocol): { tunnelProtocol: tunnelProtocol },
  withTunnelSourcePortRange(tunnelSourcePortRange): { tunnelSourcePortRange: tunnelSourcePortRange },
  withUnderlayProtocol(underlayProtocol): { underlayProtocol: underlayProtocol },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  withUpgradeCompatibility(upgradeCompatibility): { upgradeCompatibility: upgradeCompatibility },
  withVtep(vtep): { vtep: vtep },
  // **Note:** This function merges passed data with existing values
  withVtepMixin(vtep): { vtep+: vtep },
  withWaitForKubeProxy(waitForKubeProxy): { waitForKubeProxy: waitForKubeProxy },
  withWellKnownIdentities(wellKnownIdentities): { wellKnownIdentities: wellKnownIdentities },
  // **Note:** This function merges passed data with existing values
  withWellKnownIdentitiesMixin(wellKnownIdentities): { wellKnownIdentities+: wellKnownIdentities },
}

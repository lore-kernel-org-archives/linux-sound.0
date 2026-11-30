Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022656;
	b=i95scq+oOCuFk7O0aCQVfmzyzobiUfapedj9tS2p6srBiygbU0xUb6adSwpAXfmcgiGN
	 IvCadfhwksVuWaBSXrKylNgOTUgV4kD3MoO3pIlkD5RRTll/3zWq7Wrk8M4wfR93PyL5j
	 DFIDzE9vfGzrdnWipnAdExFw5o7ztyrly1WG6Fsw58gwVgx30Q+CLyhnEKSmtLYfyV6dp
	 AEYI64o1OyYeL9E+CDARWU51SrpjLcGVx3goNO7qvA9uyF722u+dSSoilVZidkn1WaGwh
	 2SFIyGqsagE5qC3wLHTU6Y8QxalBj4fhAQMpSMyz1tZq+qYKTz+WUo6NWMFxUXDDh8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HVvBWwcGT7IzC2FlDJE+Fuz9KWRxpSQZK5iHXbU82Cw=;
	b=HLBY49b5phJtcCmsPENZ++GBpVgsmA7jp12RdmIKVL2UGE7g0QBDaiHGqrfe/Kz4eWCd
	 F6pmxb/Fkc+fFsxLID3eo/AX+JT5jtdAbWCD+TAZRhcIT2kckVdb6H02WmKVdSqIaxFE7
	 MfmKckqRkE4DFHWfK4QOdfafisa0ab/k4O5gWz8Mw12RAXV+DohXvgemmI7r9jZvfITX4
	 I7PGJZ0G0FuNK9CBXcwYvFVbxhLp43gcdl2FVdOgJyrQ9aYrxnYHAhVc8yQN7QCjp3Kr9
	 fjUWCLKLGt4fOjMnotmOK5xguxsyK499EklcE7Q/+gH2jq45PldsTIMDFtkWGbgXZWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WaN7FhVg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010040.outbound.protection.outlook.com [52.101.56.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E403E606A334;
	Mon, 30 Nov 2026 07:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E403E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WaN7FhVg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=smOLYZZRo1KeG787og9+T+HCQcOGX42qJYuVoH/ziujZFwXHf0apdzh70JpgnkxdEXX/d1Wkqaq6HzoyJ0fDEt2hsTlb9c2YcH1Ay/FVZqwaumBF+KFOQShyvpldjVp6ka8LdP9GX5GSjAzL7xS0vvUI1Oe8Kk/aNWYnCjokCjZEK8j1P1cd1g5J8rKIRQ1FkE5rR7/lro0d/qVoBvNLMx6MS6HlPnOQiVhfIIgXieF15NR8ykWFnrnQo1R/WZBeZbbGCFP8wERXLq7qgSQuVZ3iQGrm514dK8sgyNjT8Jdz1JGR42Byus1QVQ1RjedWdce1LLIm8eEXR/trMqLSFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HVvBWwcGT7IzC2FlDJE+Fuz9KWRxpSQZK5iHXbU82Cw=;
 b=bX4l8gNxY377FBtqIXP03OrJj1GFvm7nUFfJg9Ra+Q6qiHTh6D9Cj7PWdhVqYZuoL5Z7JDzTgmO22wjMiaUTNvVJsBuJUBHhNkVedebN3b0ggvdEkFRraQAFTGPy7L9rPrlqwbWlH8m7Gy6JIyWaV7WbdbFFAQiCLKjhVTJgklIIDty5uk1vt5cZ+F7dW3ZxblQU4fRbyXM/rthNv4B0sm7xKVdIhPnnLXbKNXWgbjsT4FQDdyrl/8zHGrR1rW3AKnprbmEgA7LcqRn1WP77wPKhxPkbsOSPiA0MV1MqOkKaF8eJrxUOYpSComIMmoY/jcKieVPG6Jy96+d7hyXTww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HVvBWwcGT7IzC2FlDJE+Fuz9KWRxpSQZK5iHXbU82Cw=;
 b=WaN7FhVgCXinBzZr9hJMmhg5xDICQsxO+sSRxDQAhMzZcfMRad4tfP/kAhCx/LqYndg1cm5rvPtF+i3/gmjbCiAypp9ePk+RDGx2s/qSq3XyDXuv0MrND7YdHnvqR/rEoOhPdk/uWvbhXK/uV9vSKsIz4uejIvepj25ipEYZrEk=
Received: from MW4P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::14)
 by DM6PR12MB4266.namprd12.prod.outlook.com (2603:10b6:5:21a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 07:10:48 +0000
Received: from MWH0EPF000C618B.namprd02.prod.outlook.com
 (2603:10b6:303:115:cafe::3) by MW4P220CA0009.outlook.office365.com
 (2603:10b6:303:115::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:10:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C618B.mail.protection.outlook.com (10.167.249.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:48 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:37 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:36 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:32 -0600
From: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michal Simek
	<michal.simek@amd.com>
CC: <linux-sound@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<naveen.gaddipati@amd.com>, <git@amd.com>, Dhanunjanrao Katta
	<katta.dhanunjanrao@amd.com>
Subject: [PATCH v2 1/6] ASoC: dt-bindings: xlnx,audio-formatter: move allOf to the bottom
Date: Mon, 30 Nov 2026 12:40:15 +0530
Message-ID: <20261130071020.2144873-2-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618B:EE_|DM6PR12MB4266:EE_
X-MS-Office365-Filtering-Correlation-Id: f10ef8c5-a3b7-4658-579f-08df4eb10f43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	VxCsM7DqU0JPdgIwyNf7NqszGM680hHz+zUPsvRcrmhoyt+YHv+f1HYFCmJ6XDSu5r1pCVIv/mYFYqgaspotPy5uzjIp8SVd5OLUmNtvVkka2yNZE0yKpyU2k8/mgVHTFpS55wCqdZ+DGiIPMUocYHexTcANonqP2J/JkPYaLHsnl6Qss6TuGUEhHOXrYd6ARAvYJ5jttZnFoxnWO4labbGDpAUDkrFA44zYvUQn30/FCrgAezpJO8+yt5faFzR6vg7RXwbShpaT0y0mOr8k0YJqz1TPnfsDiXoA2RtHs3rGuLzPvibaaQSUW++UX6/E3+GLoSpiBcJ3O/avEsZK6k/I/0tGLYp/jaIsEzOCyHP01pKjVZjyHl3yqksD2T2WKLPhd8n57gV1NIQbUJsYwuBnWbC6pD92HSS6cS8DGw/43pETioYPKJ5yaKNlTJBOQy95CwKu8trzfExzcEyL5OPn3WclF123LDbYm9SF/UcUQS/b2BFbLQF6ajO/aLhJpdzygGeaSc7aXVFMdYIwhxLtkhMi9Ql5Bduq9Qy0om5MhSd33fJ+QjqKTSSuFV6br4V5AHPu5WI6kerMGdD3dYkDf+mrBwhY/5LgerQ1an8mKo8ZjQmFAtiyiKi3lp1n5HUM/u1G2YSTq5TFVpdkO5bxJEjF1MaCjcHQBpSr7mfpWnVRye2kqMMltE2kWCxXn7H5KZZLdhOEZu6GS78oNw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zDbXCt/fXXMdqPuYRBTvEe43nGG4bNmMFLpKLDYqMB92vesR6uoV4M7oGflJlibXLce2t1HZnXtKEufHmz3WEEUjcNdyKxXYkLbpos9WjCBqj1jXKz1VuxQWL5pYZ+FrD27JgQzOspDPk+0UBKdDTNlyzcmUEgSrQhNbFyLo+pUvLbCaHP29bBiVxx4Abny9AT7Ped9t0AAQrEqdC3+A2y3D/FiVe8E9wFRkwYRqofs6HtvKsB3eGpJ6Y5YA5rkaXHTYs/r5v1aIyg/C0tsIYj/KOv3TqEAHtKETaKGyHH/Sio5qI01O6mDH2M/N1claM5Ms0Jv7qjnEG+pGkkPn+qbYmFXZvzooHP3UZP9AoIwIIJqL8z0E7KxnCb5Fvs1+BeUdPPEMF4YIJbYxJMj0cPuEE06mM+1XWVREbm8zBqRc2IkuTqXMLeBj/Yx41S3J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:48.0847
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f10ef8c5-a3b7-4658-579f-08df4eb10f43
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C618B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4266

allOf sits between the maintainers entry and properties, which puts the
constraints that come from dai-common.yaml ahead of the property list
they apply to. Move it below required and in front of
additionalProperties so that the schema reads from the device
description down to the constraints.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 .../devicetree/bindings/sound/xlnx,audio-formatter.yaml     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
index 82fa448bd2e9..ca78ba7a5338 100644
--- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
+++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
@@ -13,9 +13,6 @@ description:
 maintainers:
   - Vincenzo Frascino <vincenzo.frascino@arm.com>
 
-allOf:
-  - $ref: dai-common.yaml#
-
 properties:
   compatible:
     enum:
@@ -56,6 +53,9 @@ required:
   - clock-names
   - clocks
 
+allOf:
+  - $ref: dai-common.yaml#
+
 additionalProperties: false
 
 examples:
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019062;
	b=tYM7nl44gdZN6qdZvUyCAUG2ozmaOARxvy9lTwKdDvxGPBrQfYEDkhkauWdThFcmabwb
	 7PWbG+z2OJScZcd2a561HTqrg9vYCs4/pA/JYTW/P/h5UhhsWg8u8BaRw/5ky1BQpnnPx
	 +o8IKZ+vLnpySTx+CUuXiLTmhBtviR0S9ExgGV+uI4Bpc0B1k/sR9mYSBm8G+RN3CqvFZ
	 vgZndu1pd/DWD98YVxaAK/Qb9BjiXfLcKo0DBYHwm4SHRr99eN3XvhG6WFaMN20KQJ4oU
	 N+Ka1C7pcv+8uPC3zhszqi30DzGrCj+8wLlZok270Y/AhPtXpcaFlVXkwlV7rPke7EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b4ZoRiedkcOPCHM9wlR1ULwol42nc4HMgi5Z4uuVkFg=;
	b=cOHvdnvSWhCDL8hyPuLv2Rgv367fm5a0IaHeQD3I36SeOELCGsqGVsNKHQP2HPsEEBnF
	 Ksjvk6Sq/A+GZOmZJusDuYzTRN+YlroyoHCpy2cWSmWnvv0sbJGYy3qxP+aMjojt7lbDu
	 vp363Bib2A7iyZmStfKwSMMkjf8y5wxVZKYzY9YoWtGWStNDks52gcJ+Ewvr6ZepYRcO2
	 Lfql2aC5w6+e9FSa8c/b5Mo/N8XCaQeEz58z7H6nU++uJ+O7IDo/vcwXZn0trtth9oikb
	 PBNSpKkbJlpDJObdFP4YZjHqFJGNRjXYoP8nU+PorUYFhdEVpCI686q84UDr9+D5OCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OI2VRxvE;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BNXCsKgF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E56606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 06:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E56606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OI2VRxvE;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=BNXCsKgF
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HbvJ372682;
	Mon, 30 Nov 2026 00:10:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=b4ZoRiedkcOPC
	HM9wlR1ULwol42nc4HMgi5Z4uuVkFg=; b=OI2VRxvEdongKddrXu2sTQDVUpcpe
	ycy8PLNtEJc+XyNEm216vNf22b55r0e6SVjFLtJXl30a1cCTbsD+v9KGfwtt8sno
	OO/dXDI7fPgw4BzoP7rQ7uxNRTJS02j7qx9KHwhN6LhJYGY2YC84+kF+9/ccbORl
	qRO+eC/RqD348mUlZUfwsb9cgmlstRIB15YBUjpQwYrFpSqEXl7kzb4bzizagUnJ
	hklfhb8KowlNjfexwN95LJZIIScu1aNwDfTyMlok0q8T2OOtK4y8FRHgy4o0IQdg
	Vj7pyLkaFfbS/2vnkrRkaWMjBcSb/1VdWt4B5Ze9UOjfHQKPI67wNSfjw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011028.outbound.protection.outlook.com [40.93.194.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8eyt3yne-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:10:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eee8nd4+uAU2heNsuzsKZdZBarCfFhQlz1RAcm2bVBAOcn/0H1d6gF2jvOfu2lZwpNVAN5Ytz3DfPRlFrN5Wy92A7t+PM4Bamp4NfPo3UyAXRUryvW3coydkU1z7BMQWYy1q+MJey6yRSgo6kW/PzFgL0LKIgQFnaOg+VWUtOXjxgYWB4POnfhgjCkBKkv8txrwYGou22Rt3pSXq0zvtQ0uADUnVm2gR/j3/GEuejQ9j49m2sBOnGYdCHJHJDOb+VUUX+ixXLAmCx7wvrxmPC29nAr7UwiLvpV4FNFypfYeZ1KsDbEh6ikZYyo8jmUroP3TECpzmNHevlRltEldrGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4ZoRiedkcOPCHM9wlR1ULwol42nc4HMgi5Z4uuVkFg=;
 b=nKqHw28fr8oNp/BJesNaJXksWnpkihw7d8JQ3ao/DCE4XQAJAJ+sDxrd4cKz/P6f0aE250putgPpS3Xyf3BqZXJNkTm4CPfX7O5FyWR/t8kw+WSPJqUissoVT/iq79qva7wcHHSpyoHP27xf5UZJneeiEuIIjWHU2FePo9tFFKZHzxMPB8iIOiM066U8IePG5LTFmL2mZzNssb6s4w8pno153O5yDlXQ5PeET/N6jHCzspPtGvuodcygcFiTBXkgWX8O9PE5fFox3Or2htDiWEnsinWe+u4x5XeS48lVJBq28Dq9Wzj8pKDQNmspGhMc5XaVofFlljCzFKlXj8t5GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4ZoRiedkcOPCHM9wlR1ULwol42nc4HMgi5Z4uuVkFg=;
 b=BNXCsKgFT+5jKN8IjelBpBZwnhcNGs+jrEmhLY0T56LqnzzkUnAeKM6JD33p9xHAxhhUp2TpKGN7EULxJBcLRR1gNexctayeektzqH0W+IVFnGYUG4OKCC64uXKLwKtWBdkZDZ+A0xX5FMg7r0g8NiCs9WHwsaGIsNo2SbvOuMI=
Received: from BN9PR03CA0344.namprd03.prod.outlook.com (2603:10b6:408:f6::19)
 by SAWPR10MB997790.namprd10.prod.outlook.com (2603:10b6:806:4e3::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:10:24 +0000
Received: from BN7PEPF00000094.namprd03.prod.outlook.com
 (2603:10b6:408:f6:cafe::8a) by BN9PR03CA0344.outlook.office365.com
 (2603:10b6:408:f6::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:10:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN7PEPF00000094.mail.protection.outlook.com (10.167.245.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:10:22 +0000
Received: from DFLE212.ent.ti.com (10.64.6.70) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:09:53 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:09:52 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:09:52 -0600
Received: from LT5CG31242FY.dhcp.ti.com (lt5cg31242fy.dhcp.ti.com [10.85.139.242])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU69nbG3694013;
	Mon, 30 Nov 2026 00:09:50 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v2] ASoC: tas2781: read TAS2573 status registers by entry length
Date: Mon, 30 Nov 2026 14:09:44 +0800
Message-ID: <20261130060944.760-1-shenghao-ding@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000094:EE_|SAWPR10MB997790:EE_
X-MS-Office365-Filtering-Correlation-Id: 52d4dbe7-94d2-413b-f2b0-08df4ea89e5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	sX3qm+4I1bTR4+fqSgcQNTVEJ6ALAo8lcyW9IN1YW5aTJbe38CnDJlrmHDlarV5jwpAWvIkP3pX6Ttu0kx2STE51iEOugdG2AZh4ukwduaJEbllAP2HRjnsvbp9mdMium5G6VcGkxYwNE6MlyzMgq7B3SZe524cXnx//Mj/g3gJcQd8IZxRr7pSwPMPdEe8hYVcAqU0q74zGYZ62Wrst+qjEGhvE8dFNPOFrARzUJmDuhbotWDzly3/jYstRXsUtQExqcntOFBVW7Fy7LaRlNb+673ipNNlvu5TkVDOptrnowKwIef396eBnnXR9W0hNM6GoSpJTm7iUc7d9c9rZW1r0hHDbwsTJ3qolelud2Jrs1txd0UpVKP1syoOzlYa1xP5fkaRk6UytlKYjEKjHXr0BzL+g8KRoo1qNq1OaDQ3OlqaXGXEgkPvcH/TZi/AYLefmEEeigrRu+hGZVKRR97fz6zK2YyAEMUL2RdAu3MuZSjuXRmtUOBlP+ACDq8KDojpz9i9LDypqgG5rNF9QE2ow52PNxwhnUwm+z/5aoK1/6biou4jLc8gZv+XvXtEGSbpmfAg5pixK0w8Jce5MYY2+UERQ1CO9pCejjyqEWQSerNy08I/sq3hKnvoLNal2MQS2c0svBDEXjd8RXJ0ANuZHjuIeUpZnrwgTpQnTTA8IWCUANklfG9lMZ1thHubV7vJhUCAdL6kWe4FgtuwvhQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FNXIFB8lscV/59qXgBXGjAwx0tBHiaQunXJ+mdl3iPRVhT9oT8Aotrg0CTaGTH9aFQuKC9E3ZMQLBLVZD+wZImrwzg24t6PysVNj1z2giaUOM8yiA7n5GnrlZE2sbbw6HAW9I+gz3dnuVjdi1H2QufF6OMHCg1oshSljUNXBbonkYf4h97BgpwG3SUl+9k0ylH83lE/aTJE3LnVcViSLyWbnOZlE57rQ4KXuPthfP8E/IqDhL1etvE+Oa/uGSzVvthl3YQN6Ek2yXf2HpPjEviG3tXS4Ru2yPZcRCo7oGJpiZh7WBCkW6ETOXmF9+k0evIyCu2/fTKgum+GLN+F6D2CP2ZuhvQR/w4j2Kvx0lhKeBxQFNGJ2WWlXXs9cHrnlfWaDAYsmEVwNaAi3Tv/oAqQQNa9Nh73w313yJwYKADFzHw3+Nwqlo7PSf3rwRPq0
X-Exchange-RoutingPolicyChecked:
	K8QULkNyyGRRvawnwwMWIz2vEUWUHv/F+VA2pYhZjfesQ28NLgX9B6zFP3K75eXVfK/VddEQFJVmJ8FuH0VzKO9NHGf/dSIXNfJ3Nn4kRzCQ4y0UNIXrglcAmxUjDD8aDfYPU//mLqAwKQ4o0Wg3pPoRN6yDUz0Ba4H/vrcxuTxCcfW2ZPYTkUPRyjI92R1ItFtlPJMR7Yl77M9lOiwYMrpPh4cgJqg+TJKLum95o5vAGI0WNAqKDvbHp7rpi5EBh9BFzhNvwkIrTdQSeJHeoEnQGwxPdyvVpH5uEFykHz2UWQvM7BjOrCJu98EnIm7Xw6LjrlA1ZmB2q5xFfp0pMQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:10:22.7215
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52d4dbe7-94d2-413b-f2b0-08df4ea89e5d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000094.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR10MB997790
X-Proofpoint-GUID: 8X8q_6IeGKcNRG1QaJ9czezKoSxSlMJl
X-Proofpoint-ORIG-GUID: 8X8q_6IeGKcNRG1QaJ9czezKoSxSlMJl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX0C+0EgnuRzed
 uG4yoHER6Gxu6fs9vNzK93NFufDGY6AMdcWw8MQyBcY20Qe0x3s+NUqxiYZITK20vP1NnPOLGsK
 9CgvMmxqRiK0wj81xt20vOlmsioowD7RPzWviARkQA0dHtRtbtnnTIzcb5sTOZscd9qXSV1rSD9
 gXMna0zTdwxwUOZ/btcjA6JCz8DjHlpy3rSk04sML9plNa7O8/Mof6rJ3T5Y+WAJyrLQDz9l+YK
 2Ox4cJCpgXBY02vyPkw1LWt8JGzb7VtUpK21X3lkeRBpQrmEpHu7W2g1i5Tskd+RdFYjlEbrZKC
 /N1DQP5E7Qk8Mr46a9SKQqL7AlS1wMHdsIMOhasL0jVGqOtE0BU2T7J77mE92BsrLjVcFv5CawM
 cOBv9dW9Iqu4odd9jxPi2QxSY9copZDiHxA/ugu8lS8+rVwWCm1p+t9jl06xbnL8RThI/Gp2D8y
 2IAomIA2gxNl1JpF6rA==
X-Authority-Analysis: v=2.4 cv=LpMHWXdc c=1 sm=1 tr=0 ts=6b0d1353 cx=c_pps
 a=auv0RDqIM0MEGdyBMEg3Kw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=XHAq13cZMEaqRE7jc6IA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX4sUxdGKFlKoB
 wXAIR0gAtugBEylYQM5VrLrUAFmizrbxLv2+/1alukCQ3IxQpQ8509lVopu3OgT9HcSlfGR4HCr
 L7NGgunUYklR+GkT5sZ0+kyrGgld6Bw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 clxscore=1015 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024

The TAS2573 status kcontrols read registers through a shared descriptor
that assumes the first register is one byte and all others are four
bytes. The assumption is position dependent, so a one-byte register can
only be described by moving it to the front of the table.

Make the width explicit by replacing the address array with entries
that carry their own access width.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
v2:
 - TAS2573_FCT_INT_LATCH was registered with the wrong entry macro;
   use TASDEV_REG_ENTRY_B1() since it is a one-byte register.
v1:
 - Convert the register descriptor used by the TAS2573 calibration and
   real-time speaker protection kcontrols from a plain array of register
   addresses into an explicit table of entries that carry their own access
   width.
 - Two helper macros, TASDEV_REG_ENTRY() and TASDEV_REG_ENTRY_B1(), keep
   the tables readable for 4-byte and 1-byte entries respectively.
 - Now that each register entry knows its access width, drop the implicit
   "the first register is one byte, all the rest are four bytes" rule in
   tas2573_status_get_common() and select the access method per entry from
   val_len.
---
 include/sound/tas2573-reg.h    | 78 +++++++++++++++++++---------------
 sound/soc/codecs/tas2781-i2c.c | 66 +++++++++++++++-------------
 2 files changed, 80 insertions(+), 64 deletions(-)

diff --git a/include/sound/tas2573-reg.h b/include/sound/tas2573-reg.h
index 6f8411c695eb..eea2263afe73 100644
--- a/include/sound/tas2573-reg.h
+++ b/include/sound/tas2573-reg.h
@@ -14,16 +14,25 @@
 #ifndef __TAS2573_REG_H__
 #define __TAS2573_REG_H__
 
+/* Descriptor of a single register field: address plus value length. */
+struct tasdev_reg_entry {
+	const unsigned int reg;
+	const unsigned char val_len;
+};
+
 /*
- * Register map descriptor: binds the register table, its length, and the log
- * tag together into a single argument.
+ * A named group of register fields accessed together. Each entry occupies
+ * a fixed 4-byte slot in the userspace report, regardless of val_len.
  */
-struct tasdev_reg_map {
-	const unsigned int *regs;
-	unsigned int nregs;
+struct tasdev_reg_table {
+	const struct tasdev_reg_entry *entries;
+	unsigned int nentries;
 	const char *tag;
 };
 
+#define TASDEV_REG_ENTRY(regid)		{ .reg = (regid), .val_len = 4 }
+#define TASDEV_REG_ENTRY_B1(regid)	{ .reg = (regid), .val_len = 1 }
+
 #define TAS2573_TDM_DET_REG		TASDEVICE_REG(0x00, 0x00, 0x14)
 #define TAS2573_FCT_INT_LATCH		TASDEVICE_REG(0x00, 0x00, 0x67)
 /* YM57 */
@@ -59,41 +68,42 @@ struct tasdev_reg_map {
 /* YM955 */
 #define TAS2573_SHORTCKT		TASDEVICE_REG(0x00, 0x83, 0x6C)
 
-/* Registers for the speaker calibration */
-static const __maybe_unused unsigned int fct_status_regs[] = {
-	TAS2573_FCT_INT_LATCH,
-	TAS2573_FCT_STATUS_CTRL,
-	TAS2573_FCT_STATUS_BINNING,
-	TAS2573_SILENCE_DETECTED,
-	TAS2573_OPEN_CIRCUIT,
-	TAS2573_SHORTCKT,
-	TAS2573_FCT_OUTPUT_R0,
-	TAS2573_FCT_OUTPUT_R0_LOW,
-	TAS2573_FCT_OUTPUT_INV_R0,
-	TAS2573_FCT_OUTPUT_POWERTOT,
-	TAS2573_FCT_OUTPUT_F0,
-	TAS2573_RE_OUT,
+/* Register Array for the speaker calibration */
+static const __maybe_unused struct tasdev_reg_entry fct_status_regs[] = {
+	TASDEV_REG_ENTRY_B1(TAS2573_FCT_INT_LATCH),
+	TASDEV_REG_ENTRY(TAS2573_FCT_STATUS_CTRL),
+	TASDEV_REG_ENTRY(TAS2573_FCT_STATUS_BINNING),
+	TASDEV_REG_ENTRY(TAS2573_SILENCE_DETECTED),
+	TASDEV_REG_ENTRY(TAS2573_OPEN_CIRCUIT),
+	TASDEV_REG_ENTRY(TAS2573_SHORTCKT),
+	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_R0),
+	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_R0_LOW),
+	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_INV_R0),
+	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_POWERTOT),
+	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_F0),
+	TASDEV_REG_ENTRY(TAS2573_RE_OUT),
 };
 
-static const __maybe_unused struct tasdev_reg_map calib_status_map = {
-	.regs  = fct_status_regs,
-	.nregs = ARRAY_SIZE(fct_status_regs),
+static const __maybe_unused struct tasdev_reg_table calib_status_map = {
+	.entries  = fct_status_regs,
+	.nentries = ARRAY_SIZE(fct_status_regs),
 	.tag   = "fct_status_regs",
 };
 
-/* Registers for the realtime (RT) speaker protection data */
-static const __maybe_unused unsigned int tas2573_rt_data_regs[] = {
-	TAS2573_TDM_DET_REG,
-	TAS2573_SPK_COIL_TEMPERATURE,
-	TAS2573_RE_OUT,
-	TAS2573_A1_OUT,
-	TAS2573_A2_OUT,
-	TAS2573_EXCURSION_GAIN,
-	TAS2573_THERMAL_GAIN,
+/* Register Array for the realtime (RT) speaker protection data */
+static const __maybe_unused struct tasdev_reg_entry tas2573_rt_data_regs[] = {
+	TASDEV_REG_ENTRY_B1(TAS2573_TDM_DET_REG),
+	TASDEV_REG_ENTRY(TAS2573_SPK_COIL_TEMPERATURE),
+	TASDEV_REG_ENTRY(TAS2573_RE_OUT),
+	TASDEV_REG_ENTRY(TAS2573_A1_OUT),
+	TASDEV_REG_ENTRY(TAS2573_A2_OUT),
+	TASDEV_REG_ENTRY(TAS2573_EXCURSION_GAIN),
+	TASDEV_REG_ENTRY(TAS2573_THERMAL_GAIN),
 };
-static const __maybe_unused struct tasdev_reg_map tas2573_rt_data_map = {
-	.regs  = tas2573_rt_data_regs,
-	.nregs = ARRAY_SIZE(tas2573_rt_data_regs),
+
+static const __maybe_unused struct tasdev_reg_table tas2573_rt_data_map = {
+	.entries  = tas2573_rt_data_regs,
+	.nentries = ARRAY_SIZE(tas2573_rt_data_regs),
 	.tag   = "tas2573_rt_data_regs",
 };
 #endif
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 2dbbd13f5e81..f59be9d7ac31 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -1549,7 +1549,8 @@ static int create_tas2781_cali_start_ktrl(struct tasdevice_priv
  * pack the results into a report.
  */
 static int tas2573_status_get_common(struct snd_kcontrol *kcontrol,
-	struct snd_ctl_elem_value *ucontrol, const struct tasdev_reg_map *map)
+	struct snd_ctl_elem_value *ucontrol,
+	const struct tasdev_reg_table *map)
 {
 	struct snd_soc_component *comp = snd_kcontrol_chip(kcontrol);
 	struct tasdevice_priv *priv = snd_soc_component_get_drvdata(comp);
@@ -1565,40 +1566,45 @@ static int tas2573_status_get_common(struct snd_kcontrol *kcontrol,
 	dst[i++] = 'r';
 
 	/* Emit book/page/reg triplets for every register in the map */
-	for (j = 0; j < map->nregs; j++) {
-		dst[i++] = TASDEVICE_BOOK_ID(map->regs[j]);
-		dst[i++] = TASDEVICE_PAGE_ID(map->regs[j]);
-		dst[i++] = TASDEVICE_PAGE_REG(map->regs[j]);
+	for (j = 0; j < map->nentries; j++) {
+		dst[i++] = TASDEVICE_BOOK_ID(map->entries[j].reg);
+		dst[i++] = TASDEVICE_PAGE_ID(map->entries[j].reg);
+		dst[i++] = TASDEVICE_PAGE_REG(map->entries[j].reg);
 	}
 	dst[i++] = 'D';
 
 	guard(mutex)(&priv->codec_lock);
 
 	/*
-	 * Read each channel: first register via single read, the rest
-	 * via bulk read (4 bytes each).
+	 * Dump per-channel status to dst: channel index followed by one
+	 * 4-byte slot per entry, bulk read when val_len is 4, single-byte
+	 * read otherwise.
 	 */
 	for (j = 0; j < priv->ndev; j++) {
 		dst[i++] = j;
-		dst[i++] = 0;
-		dst[i++] = 0;
-		dst[i++] = 0;
-
-		rc = tasdevice_dev_read(priv, j, map->regs[0], &val);
-		if (rc < 0)
-			dev_err(priv->dev,
-				"chn %d %s[0] rd err = %d\n",
-				j, map->tag, rc);
-		else
-			dst[i++] = val;
-
-		for (k = 1; k < map->nregs; k++, i += 4) {
-			rc = tasdevice_dev_bulk_read(priv, j, map->regs[k],
-						     &dst[i], 4);
-			if (rc < 0)
-				dev_err(priv->dev,
-					"chn %d %s[%u] bulk_rd err = %d\n",
-					j, map->tag, k, rc);
+		for (k = 0; k < map->nentries; k++, i += 4) {
+			dst[i] = 0;
+			dst[i + 1] = 0;
+			dst[i + 2] = 0;
+			dst[i + 3] = 0;
+
+			if (map->entries[k].val_len == 4) {
+				rc = tasdevice_dev_bulk_read(priv, j,
+					map->entries[k].reg,  &dst[i], 4);
+				if (rc < 0)
+					dev_err(priv->dev,
+						"chn %d %s[%u] bulk_read err = %d\n",
+						j, map->tag, k, rc);
+			} else {
+				rc = tasdevice_dev_read(priv, j,
+					map->entries[k].reg, &val);
+				if (!rc)
+					dst[i] = val;
+				else
+					dev_err(priv->dev,
+						"chn %d %s rd err = %d\n", j,
+						map->tag, rc);
+			}
 		}
 	}
 
@@ -1638,8 +1644,8 @@ static int create_tas2573_cali_status_ktrl(struct tasdevice_priv
 	 *		Sine gain for Device #i (48 bytes)
 	 *	}
 	 */
-	ext_cali_start->max = calib_status_map.nregs * 3 + 3 +
-		priv->ndev * (calib_status_map.nregs * 4 + 1);
+	ext_cali_start->max = calib_status_map.nentries * 3 + 3 +
+		priv->ndev * (calib_status_map.nentries * 4 + 1);
 	cali_ctrl->name = cali_start_name;
 	cali_ctrl->iface = SNDRV_CTL_ELEM_IFACE_MIXER;
 	cali_ctrl->info = snd_soc_bytes_info_ext;
@@ -1685,8 +1691,8 @@ static int create_tas2573_rt_spk_data_ktrl(struct tasdevice_priv
 	 *		real-time spk data for Device #i (28 bytes)
 	 *	}
 	 */
-	ext_cali_start->max = tas2573_rt_data_map.nregs * 3 + 3 +
-		priv->ndev * (tas2573_rt_data_map.nregs * 4 + 1);
+	ext_cali_start->max = tas2573_rt_data_map.nentries * 3 + 3 +
+		priv->ndev * (tas2573_rt_data_map.nentries * 4 + 1);
 	cali_ctrl->name = cali_start_name;
 	cali_ctrl->iface = SNDRV_CTL_ELEM_IFACE_MIXER;
 	cali_ctrl->info = snd_soc_bytes_info_ext;
-- 
2.53.0


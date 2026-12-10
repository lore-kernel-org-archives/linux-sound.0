Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888071;
	b=FLTnwwRqQyhphvwxZY6X3mPeixD6duB4nxy7l+Xev5ayOiU0a+gQMvYH46WsSutiipeg
	 TmvCaVjZOApFFW7m6hc2qbQKvBt8yEWb0A5MP3mPt30jJcLQfbE4PAMFA9nGVMmjVUHcs
	 Fwleg+tGN9OPLREZHFvV82joS7X07qFGzm50oZsE7Vwj1PVCF24PBZn5caRPKIftXjDcF
	 YLrGxSMsPeu/tSEFhWlvMqwsdLDg3gZ90Vzyzij5+Bp7F+SDPZrkKl0R3hMFqNNKazy47
	 FZAjZSLidAKoz/zP79fez5qL8jrRqM1XvZZBSFGvpeIYYWyPkz+BZCPCuWetIDeUZEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888071;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VzeS5+sAKH1oTyMplG0VOJ4yoR89i+2gImcB3g/aqTU=;
	b=xDGborysY34hTywDoLz7l2d70XELgYeemh1kPqzQQsHofqifMy3RaQW9VBPhax9X6hQL
	 Go9SiBQFxqVlqCrJ2StrwD+oB5H09bm89/VyM5nrTdlqG3/GwQaX2UHmLHJ5ewFAWmTb5
	 WNUTtEoU5Z0YnJF7j1a81juvAJzyVo8Skdohb5PKgfi+eQQocuWLC3phoRNMDA5Na73FK
	 tpt267Rrxvx5wWDCUP3LkaGaTV274U7PF/Cr5/NPaAmZ7sLUGgO4g6kb/JuCiLMbx6LAM
	 1/LeS0Xvzm5zxRyht/4EG7jRsYtR2TvUucUlVignANEaEsXjxLL1ewSOQvohAPqW3Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=N+jj4VDy;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GdIEOHiq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA870606A31A;
	Thu, 10 Dec 2026 07:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=N+jj4VDy;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GdIEOHiq
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA7HvFB2550759;
	Thu, 10 Dec 2026 01:34:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=VzeS5+sAKH1oT
	yMplG0VOJ4yoR89i+2gImcB3g/aqTU=; b=N+jj4VDyVJMpfI4yXLu6VcIxJp+PU
	TjBiUAeXIRr6cmL3Obo9ukOMq/wkWjs7uLDf7bri2UY9IqtjuMXwPUxlTEf9VMrg
	decgFFwKiTVaHqWipMw4zQjdwmmQUbUZiAF3us+nq9UCKtIcg3FCp7dwTX1j1ol8
	7YGcZE6VojsgFgLmLSISN2lmuYeEGjDDAMhX0ciBoo5jIgtN0ITZTBRWzIyS5J1i
	h8q0yXa6JcO039UbatjeRNU1l4nSLnWsWdjytnLH6O2i4hHSjPaxg/+Jv/9xahAH
	F9M1A7tpnw9Kwmx1/UYlc8CBzA+X3fn8UY3dU0yQn+0Pfqdj6gKTp5viQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jfqjrr2wf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 01:34:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BHEoF4A5tjoaPEXgR3br8T2t45Zdbz8MkRDzgiwHVN/C7XGKPTG/ui3ivVF0f1EDQ938tr2iOx2hAMmdOrEqDERkyIu9dYr+ySfINgq0CK53iyCqzB+4so7tfV3BnGxuHWKc+wKmbyvU+IWD3aPpsTFewYtXU+HvyD3Avq/hcRWBXrTn28b3bojo0kDaM5ZKuasPFe+qEvY8paKfUc3XKi4AZ8dQ7GqC/5oCrR8c6Ney87a6PPdQ+cJNSKIkH/sBNFdkZAyaoKIQp5SoZb9bo+sdMyjDqlkVBeUIff7HhRLdM5k6ek40CQXeIPO7yj5jzZ7KH+RHOFsI8OeyodkN0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VzeS5+sAKH1oTyMplG0VOJ4yoR89i+2gImcB3g/aqTU=;
 b=SIiaB5h0KqQ5jWNSn5zD3VjJEV5tUsF9u7b96CN2ZsZqgeu61nG/oV/9pqT3MYc9ntHfqJ9E4oP4BP7QUXwFhcQOysoNaIkXoIGi5XwZepw4q7w542fFa/zTsUhgBZZ/ekN5bD2VJvNRRdDNw5e358xw7e2WiP4UwR9dUvSdKjL4bjk2kR3xQBlTzPogaFL307Lq/0puJYOJ3XacGGbB7YsBo0t4fHJTT8A6/VAzEYhT8miRisYnlIJXbMkuJx2AFiYxVJnWR18Af7ZIvG9ZsRVUF1HZRXXC8Ch75w2E5FxOxCUn6Aepjw1j4eKz+Ltw+iYOV2dFliXxMGTuLHDNdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VzeS5+sAKH1oTyMplG0VOJ4yoR89i+2gImcB3g/aqTU=;
 b=GdIEOHiqtYBhr/9Uzr9F8O7q7yKPx+lbU0xTDWpOUasQEntkuhTI+ZJ06Q1XkUQ0mpKQlISz6MBIARjyJ0kDk0fi8swNqAfg6bT30k0k1AMry7Il8yC+QyO2gsYc7cfxtbsj5R9bVy83OPOlBGsUYyk5pVve1zgGBb6r3jIBeoU=
Received: from PH8PR05CA0009.namprd05.prod.outlook.com (2603:10b6:510:2cc::26)
 by PH0PR10MB5659.namprd10.prod.outlook.com (2603:10b6:510:fe::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 07:34:06 +0000
Received: from PH3PEPF0005961D.namprd05.prod.outlook.com
 (2603:10b6:510:2cc:cafe::2c) by PH8PR05CA0009.outlook.office365.com
 (2603:10b6:510:2cc::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.1 via Frontend Transport; Thu, 10
 Dec 2026 07:34:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH3PEPF0005961D.mail.protection.outlook.com (10.167.243.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:34:04 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 01:33:48 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 01:33:48 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 01:33:47 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BA7XgXd695484;
	Thu, 10 Dec 2026 01:33:43 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS
Date: Thu, 10 Dec 2026 13:03:11 +0530
Message-ID: <20261210073311.3628-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961D:EE_|PH0PR10MB5659:EE_
X-MS-Office365-Filtering-Correlation-Id: 018b3e65-0514-4041-162f-08df568ff800
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|261009223027099003|6133799003|18002099003|261028144727099003|261021121427099003|10067099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	4x4QSsD5Si54vrAlxEbNwcvrQ+GrQZWORPTP/fXSmR/RdzOkAcZsVxwtt0qfDBO4D1zbbMj8gaS67FnS98mfjMQUKmmo/5VvIBPvOieFKslrYp7iSOEx3r8iKNx1cDIS35Evm7OmARWP2XeM/uN17IrIQmWTQ50WwlI+WkmBRVNOip1QlItltbW74J0ohLofyUZA+ru78Km8BWZz8XWp/ciTq3HiCBC2tXpJtq450ZuFt0X/HWfUYHHF+OMwHtDKHvxNFgvUezCmqWUBkiCZuCyYYRVHT0tLTvgpQUJyS3jzaLyxJxvJn6RNnHcNpC6f77K1QELlnlYNAf9h4uQPdvmgZuRPVdJghoutRAWIVq3XZ+1GwjQ4fbVt0vvRnNufX6gAVNdRdpZUTm4TmP5b+//W+NFcxfAt0kb+MUA5WPQVq6KUWcFcFP7gDJJNXEPVogg78s0UbUdnFUU3PLKCmpNqFUaD3dghOSZ0j9RjJfUTEaPnrOhyQ91XDm4pD1QbxloFVh1jyYa5NHXaf0oZ2hkCS7JNJh/Fe+fx3O1rZIrCsYA522vITsSZ0RcQGdf74je5ulZ5+VpIXg0oMpzp7uWCdzD7AqDos//+ILuLx2EfDzT9g6WIzVdi1RtoUKux/drzOaN+Sgwt3lGcnu01J5QxbOUnN1GN+qKO1MMcmG2Ykd1AQ2FOToim273i1D6mIi2/mSYUMuvE82mdRgO02Q==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(261009223027099003)(6133799003)(18002099003)(261028144727099003)(261021121427099003)(10067099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+O3o1NaGfmYIAw46bwHmjiDYAeq31q30V5/lz42DbiUGqrG+RXRq4lq4ONcBWSRbWFXtlCvvbFYwTaclawBGRc+1q519A9XGEHwuNuChVZl/DjB70zB1s+pvkzZQ16PMbdu5+mjPAH/VimOl8woE2StPrr3mjaCuB7qzTpCO0c6grGGYny9Q+hbxQj9pecKjDpj1MFsJDWMszYO7ozcLy1irlfr+KMkjWixVIkEIwWlkQnHWtzJSI9aSkg7vrkMu7C2wkIV9M4oKeEABBWa+XVL3IFUn6io8YOy1+MDKJIu+qy4YrRZUxoXNZMqTr1/5eAENW9Fu0F3+WQSmN4yJ3zbShEFdNajqmz+3Vdn3XKwkg/C+vKbSfx7XuX1CXnLFXSLjDhR7RcHANLJHEAfDUDziVpTLIIrWUHL6mClXDcQBDkoZaGebcdZHb1/BwYa6
X-Exchange-RoutingPolicyChecked:
	P5L63dGkV3s887GOuAj2wv1nJ+Os+quJO2iLeFDLRW9EBnGCDVSKQ/82NBgzKpssukFP2rqXKY6o2pW+0oi/oWYaIEb6pWRTBned/q9h95dlIyM+B7gA9k5QqXQnIt3BwrnloZygAmwKF7rU3ei48/WLAtVTIkDZz7R/coTrbSuMBT9hcQnSsETtMtm8Z1yFNMtj8yWerSQTjpE1oO84JKS/eUtj1YjvrLHRdHZGKR9tKRoU+lo2yZtI6lLaw1vZtuJ2iQtyMyE/lpd/5I+7xdcyPMnSt6/jQHNLj/gaGg5/2t/KMdr/lMwI1oIKHoZ6/bV5t+wrmVRA8Axj3FqHhw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:34:04.9946
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 018b3e65-0514-4041-162f-08df568ff800
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5659
X-Proofpoint-ORIG-GUID: tuNcJAn3oBTDeKGNhyI8YqofD_Ca4KCs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXxJHL9S4+4MhN
 dkF0ug00rU9ZlVWo2NzL+34tufPUb773J8y+/AciywpZ8o+cJkuoaxBMsSk8s51CY0pZTp3QRj9
 ZS7BK8ZJRWcSEvGb66JJ+Q+qfDv0Zo7kdxhkQPfgSev0Um6WeUIheW5TZQ4ZlfBw2wRYs/1YR1f
 t2NZWwdHxKRLmxsLfB8WjKg7Q/TOuXuhhw2CWYUAS8GVyRVedjIheN1kCT1E0yYSwCI0Hp5UYsD
 /66aeF7snQVntnNjU2pTe85u16YEMe36jwZxdZewwJ0ObN9evzNAN71nEQDilX3RWCAQaAamsM/
 IyAOLR8GOKaAbsGF48CtvVy7AuaQ3ia8sPjREmWOJbqpR79/LbcsjLHNEonTngHoFEcEhKoGiv0
 JbNIl9YwLjmWhJ8hQfYu7ysOBjeWDJNfJeLYvujS8gTXrqaFo0ssfNFGEcPqEVfJQO+OWUb6QES
 7KEGfbA7aWT2Xa8V4oQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXxGvdHUU6R1vk
 Kg4dlQO/iaNTmXQQGmL9mZhzQ93/q0Z8BmL1buqoqP3GcW8XbwVvFPLfEWFHCVEmgeYmkJwqCeJ
 GzWP666Kq/2ArtfgCxePQ3fwIclfpIE=
X-Authority-Analysis: v=2.4 cv=e4ST2qp/ c=1 sm=1 tr=0 ts=6b1a55f5 cx=c_pps
 a=Pvk2fBMKoGc+EtVHRePnOw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=RNSg1zzompjSzvmA-W0A:9
X-Proofpoint-GUID: tuNcJAn3oBTDeKGNhyI8YqofD_Ca4KCs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 suspectscore=0
 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100028

  tac5xx2 driver exposes the max speaker volume to 6dBFS
via mixer control "tac<partid> Speaker Volume".
Cap the max volume to 0dB to avoid clipping issues.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 sound/soc/sdw_utils/soc_sdw_ti_amp.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/sound/soc/sdw_utils/soc_sdw_ti_amp.c b/sound/soc/sdw_utils/soc_sdw_ti_amp.c
index d0ae5d7ef..83b0ce381 100644
--- a/sound/soc/sdw_utils/soc_sdw_ti_amp.c
+++ b/sound/soc/sdw_utils/soc_sdw_ti_amp.c
@@ -15,10 +15,11 @@
 #include <sound/soc_sdw_utils.h>
 
 #define TIAMP_SPK_VOLUME_0DB		200
+#define TITAC_SPK_VOLUME_0DB		144
 #define TAC5XX2_WIDGET_NAME_MAX		32
 
-int asoc_sdw_ti_amp_initial_settings(struct snd_soc_card *card,
-				     const char *name_prefix)
+static int ti_spk_limit_volume(struct snd_soc_card *card,
+			       const char *name_prefix, int max_volume)
 {
 	char *volume_ctl_name;
 	int ret;
@@ -28,16 +29,20 @@ int asoc_sdw_ti_amp_initial_settings(struct snd_soc_card *card,
 	if (!volume_ctl_name)
 		return -ENOMEM;
 
-	ret = snd_soc_limit_volume(card, volume_ctl_name,
-				   TIAMP_SPK_VOLUME_0DB);
+	ret = snd_soc_limit_volume(card, volume_ctl_name, max_volume);
 	if (ret)
-		dev_err(card->dev,
-			"%s update failed %d\n",
+		dev_err(card->dev, "%s update failed %d\n",
 			volume_ctl_name, ret);
 
 	kfree(volume_ctl_name);
 	return 0;
 }
+
+int asoc_sdw_ti_amp_initial_settings(struct snd_soc_card *card,
+				     const char *name_prefix)
+{
+	return ti_spk_limit_volume(card, name_prefix, TIAMP_SPK_VOLUME_0DB);
+}
 EXPORT_SYMBOL_NS(asoc_sdw_ti_amp_initial_settings, "SND_SOC_SDW_UTILS");
 
 int asoc_sdw_ti_spk_rtd_init(struct snd_soc_pcm_runtime *rtd,
@@ -139,6 +144,7 @@ int asoc_sdw_ti_tac5xx2_spk_rtd_init(struct snd_soc_pcm_runtime *rtd,
 				codec_dai->name);
 			continue;
 		}
+		ti_spk_limit_volume(card, prefix, TITAC_SPK_VOLUME_0DB);
 		ret = asoc_sdw_ti_add_tac5xx2_routes(dapm, prefix);
 		if (ret) {
 			dev_err(card->dev, "Failed to add routes for %s: %d\n",
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911785;
	b=Laxqr7W7T2etprkQ39q2PP6zkpkh1p2VWZqc+sz8mOnw5Bkr1XljmUDlD3xlDaSd1NJK
	 Uuj7IQWLUCyuDwYMMdGXuA9movtXcMohBx2+AQTodn9qoGGwSIuelTv+uqTcfRv4Tzoy8
	 YapgzUQRj3+nT7FEXBp0v3d/CAtR6nwuo7qljEtJ/YaY0KM/VGFCnPS2amm+toFed5laM
	 fzTsyCm3qYFeDnZgnAZunrb/eDAa19U2pXOCBkSe/sCIdgkpiGk9/fruwOoZhEwMWPmk2
	 +HboPThJXfhWYjZWhk3oc/Z/4ECNvH8TWP4RpX7oasGm0ja1+m7b2CHGO1zpx7EZQQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911785;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uXyiD0l81VCutVLJIlHBomX6CdwZ7GJxP8X5ZyChH0k=;
	b=gqFZoskrCTEtRfsw/BR7wZV3bjlhg/rg9Wwgvbr0MMbu5DHITjFsWexoNCZDU+qWhD/D
	 FbG1HK3BddGgYB0+tq+cHcwVjjcPHwwAZN8m7ZOgUrIUSd0nAxbnAJSAiZ5/AJ3nMJjJN
	 Chafq0ABKZWDPn6HzB0UMfOfxD8b0VfeK8UQAp7cBY7EX1kUiygLEeEwEt8v9znx6toHS
	 UX3nbViwDr7SDiN9WjjAikSxW9fVhbM3iEzpNUBINQOWijvHuFzFrWWeSf3STL0OOK1Yf
	 yLqdHC3s6aAM8iaHGINQ3XPrzT1jZgsMRWSgFnNMYQ77HSZ+j6uqnTjkXCkZMgASCow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k3iNYtzp;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VYOwPkwK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B12606A325
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B12606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=k3iNYtzp;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VYOwPkwK
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BABSAH13524143;
	Thu, 10 Dec 2026 08:09:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=uXyiD0l81VCut
	VLJIlHBomX6CdwZ7GJxP8X5ZyChH0k=; b=k3iNYtzpAOFMOdJP4VdP94ML9B7az
	GEOp1ICuhGt6wyVW4v+1z5GOcDh79onxiXb6lgH923wXC1lFoOMCLKuveoLm2I6V
	OQ+tQiQSHe7yRs6XdtzHl3ee7a1coH/ADLHIRB+fHSJCN9rFqyvKCZYwIIDM+WUe
	LL+h5ZAaYB7Y4jXvLtdgenDUbfjiK14L8zAUv9s+5bffCWAzKp6dv75dnVEAj1Rg
	rCLetDAmrGlX+wGW84SMTbZA/kj/zcAJuUXtS8/QgsaehsCXegVbgddkgiQJK5Hu
	2EHur+yTUm+x7mmkbkbFpHaOB7J9uW4o5mTUbFnPcMK0XFWD9PgX13WGw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012029.outbound.protection.outlook.com [52.101.48.29])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8d6dr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:09:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSAbyaduLqCJkwjB//qS4GP/o+wLPrD5u4AOGvjIiNxEmIzv5FNYUy/XiZ7HkhQeRGRb44DKONbrNZ508mT8dm0tmNhlWnylED2GYcXByAal6rj4LGZFJOWrnVtyXehizYwwTW9tdf2Cdqrb/rYaK6TRUbPrc+eoNsvQgp/Tpl1hBGUR2axgHJgIOkOgenbcUMG+PvFAutImHT6/PQo0+DiWsHtHhUZuSNnVrOV7hdvumoU7Mc25EQZL5wa+K/6YZQWF4FVU7YV5fbcnK8+ZB6hjVr4Og5LsX2A8B2JGUPuTsxyn16zXgK6YFhAtuHBBy1WHa/TtWw0nEz73nS6ZUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXyiD0l81VCutVLJIlHBomX6CdwZ7GJxP8X5ZyChH0k=;
 b=yDzWceNIKwRVMBxxCIWC91aQpv6hGZ8tTSpzakB3iVkJ6fce7qN7Id2/vcyj1Mv37NVHIdBc4kIX+ktclAP5C38k0aArQvgxOuc2C08DREaj4/wApQhnwo0srDZ8HA+aUyQiDf2VLZfiGghuUFFYID/Pgm9XXix8bWo+ySK88mJPFd2Uy2sQ9WnBZxYFwDCM3P6EZzqhWdxFIupPYhbujUS1/cTi7th6kTM90jFlL1BoePJ2LUPqgembXJDWqMn/K0oagdRcaN/f6pzcYfWf4YxdEF+/ZikGLQ+ovN2lf1LcowSl+19Slboaf6fTFCV5USNYbYufqKIlflz5Qa1aDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uXyiD0l81VCutVLJIlHBomX6CdwZ7GJxP8X5ZyChH0k=;
 b=VYOwPkwKKwYMiApOD/TXXQ/jUC5VwdRhS6gihhKmHU6hgk93i6+R91hH7d8A181A8KAgC2vJGi5ATVQsijJUQlpELqvHRoTb99jD5Y8cEl9n4uqn80VvPKjj+E+8TAGrMAeRqqk+vk6Tv54kRJOgniBOIDCAPUPXiylRAwQ9s84=
Received: from CH2PR16CA0008.namprd16.prod.outlook.com (2603:10b6:610:50::18)
 by LVWPR10MB997862.namprd10.prod.outlook.com (2603:10b6:408:3c2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:09:19 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::13) by CH2PR16CA0008.outlook.office365.com
 (2603:10b6:610:50::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:09:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:09:17 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:08:14 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:08:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 08:08:14 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.161.194])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAE8ARL1268380;
	Thu, 10 Dec 2026 08:08:11 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: tas2781: fix wrong page address of TAS2573 realtime registers
Date: Thu, 10 Dec 2026 22:08:05 +0800
Message-ID: <20261210140805.988-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|LVWPR10MB997862:EE_
X-MS-Office365-Filtering-Correlation-Id: 4043d560-96c1-4544-6ee4-08df56c72dc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	WAGKzhPvcxv6bIj0RPKnx3TdGKkcbgREPF89oR3gA0oJCPeGJzXuiDPEnw9CnP/2HSjlVWYVSb/lu9wJhaf7ughhuFLU9ATestyNv36Eo2r9lfObvaH0JCkRlRvAK9rSZyjVoGUkXN+kzzkt5QTFRu+VrwQ7dhCstYAFSxYCtyy7lboKirX/f5jgcODtzejQOfs9eU08cioYgIMSQnAy+7zLyw51pmbpPDVylkp7Z5TAG8wCFdN6BAX+1SfVMxEYodzzGzmSCfx/FB3cO1gWZSssCwC5kXi8Apsnef+j+APIIvcw9qzqNLefypLnfzB0x/0usY5WbCZ80MaZCoNG0FYKhpX45Eox7gzJtwmRv7IqSV3HWKcz/umWfJ+5ktFAppleU2kSRyTJW2ujkyAaBUigiUudbCcbMUmwwy2UnKPARrmcw24troikFmjTaLMSdho91X3j6tM8h1R21NoUJM0bFGYyfLJgXckhl7C54z47ZNzFho3pbFcF1ISlaP4154Q/aWUuSXqjZxijyxBPmpFckHy1+crGR67oJKrhEcmjhLqiPNmlQcNZ7tum3IJ9VyW5SXZ3hJP1HywQV5rZAHBeOr8ZmvA6GMsRazST/DyTbOClu1qYqEhVnG0jMDVryLvqr/jCQrRGDpaYy4dKC+GXjFqKWt/lbmVVgYLODkJkpY7SSZvs3lxCgOaN8kYAk6YTsgGsJ0BUoCnC/9tFTg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CbfNpv/jWLsU4Scth5hlpME65HMZO1dwllbVfcP3a1CyfRGSnrsJvPtZoKr5zI+fvwFEe4p3c4oEf3w3b+i9/lBt4L/pa5XHISVToAnLHezCsuqAYWb1tJj+7Rda2pxZwPtJXkQP0WSaR8va/uMONV7nIDvzoJQXKe/yfg+0YcnvZ7SGlGsaJL9+2uxRLAHmvgM9H3uKtkaX8xLsmWm0S2uR6A22j7rx+w6plu4LGZ3L0RHoVtcTn9FZqLp7KPaXBQ2ipi5FM1XhKNuF+2XT3kCIqN/zKGgRtcMUJPIE2RLych0tWtjXQ7ns9O4yCqbwXzNXYd1lo9sA0VTUWfwJACASmT22XCV+cQNp9cEEvIaqeQCFFrHWOvZbaHgmRE2KtOdKIWLujf8R5Yk7EwSNRJnjDY53tXglWLvl2li2Ee0z4aXMY2QIwQABdmn1qd4o
X-Exchange-RoutingPolicyChecked:
	fREDJ4mgaUnpSJeXNtQxJcLEtNYQ7uwZ0ReXD+MOkPGWYydcoT/0uNQePDznqWYAV6ev0T+2yimbQm4IO6rYfNeX/qlvSPPEdOyKWOLKjXstb602qB08AiHll0F0/bnc4cf/lady7LO5q4QX4C06jK/GOTOkt51tgG12fBlg2zmszfJvsro6TlbciDXJIAQlg9I2IMSDmwjAfBb+wetawn6/8ctK6IhBE8kPmwDRMuJrl91goMQVWQSPdyvI5dBH+Z4XoIxUqKj1p0dDQU+OP5L7W3lWOaUX09Q7pqKQuaSynLHQfo6KsWiW7AiTWqTnPUNp5c4BQUQadpKByoc0uA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:09:17.4735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4043d560-96c1-4544-6ee4-08df56c72dc0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVWPR10MB997862
X-Proofpoint-ORIG-GUID: J4WO0Q0UatERxvTApk8wYo5yGlxtHauE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfXyvuKWnH6YzkG
 bv3wHXG2Ww6jJXlK2U7Ygl/5ouRDf961F/d9eg3ZhCM8IQ/KODCpGdg6f52ZpiVGwo4a6cKPKA4
 QsFT4i+O+BGtmkHq1Q0g9pgcB5Q3BYo=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1ab293 cx=c_pps
 a=lBl9kuBVfjPHxW47UHPt6w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=tcWfvuVRi6FmlnlABYcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfX8t6Lb1aEJ/u9
 heF/73cJoQRA/uS6Wj2l1/4QbZEXMoZkMiKTaupE+gwaN02Qv3K9dZMmXkh0Fv3CQmt7JrBERdk
 ChlYCYDm7ch1j09YsZ7JnUOXX4EGpw5Ys8nn0E5SzI7R7c2A1uGm1sO5dimv0HgKsLCPZiIBkZK
 UPgKuL5+SY2yjpkL0ZHVFtxF2tPaWDQhf3dgu78+N/RK+waTQD1YrW+JtbrR5sPeuQC9qvuLMG8
 yEdi2z4GHLjZmlIc8t+07mTDDSzX+83dGhnhbJsMVeh2wGakhI1qzzAj4470rsgf29P2hnvICaf
 CocArcjJ+fUR//JuPOx8LyZMgK8nEsXnQXQ2jLGIZ9ZhNgZT18vLhOHRZ1xaAPBW2atSW8VUQPV
 cLPGf0kHK5a5WOXNCxEChTiZ6SibKWduHgurT09hqosh+CMSXQ3xFOMnMrBP3Q0W0JMQ0J7XG2u
 YtwUTONeYtBA4x2wQIg==
X-Proofpoint-GUID: J4WO0Q0UatERxvTApk8wYo5yGlxtHauE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100056

The realtime speaker protection registers of TAS2573 are located in
page 0x65, but several of them were defined with page 0x00, which made
the driver read back data from the FCT (calibration) page instead of the
RT page. As a result, the RT kcontrols reported stale or meaningless
values to the user space tool.

Fixes: ce50ca8992db ("ASoC: tas2781: add TAS2573 register definitions header")
Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
v1:
 - Move TAS2573_SPK_COIL_TEMPERATURE, TAS2573_A1_OUT, TAS2573_A2_OUT,
   TAS2573_EXCURSION_GAIN and TAS2573_THERMAL_GAIN to page 0x65.
 - TAS2573_RE_OUT is used by both the FCT and the RT status tables while
   they actually point to different addresses. Split it into
   TAS2573_FCT_RE_OUT for the calibration table and TAS2573_RT_RE_OUT for
   the realtime table, so that each table reads its own register.
---
 include/sound/tas2573-reg.h | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/include/sound/tas2573-reg.h b/include/sound/tas2573-reg.h
index 2dc8cef329ca..d26962ec149c 100644
--- a/include/sound/tas2573-reg.h
+++ b/include/sound/tas2573-reg.h
@@ -34,6 +34,8 @@ struct tasdev_reg_table {
 #define TASDEV_REG_ENTRY_B1(regid)	{ .reg = (regid), .val_len = 1 }
 
 #define TAS2573_TDM_DET_REG		TASDEVICE_REG(0x00, 0x00, 0x14)
+
+/* Registers for the speaker calibration */
 #define TAS2573_FCT_INT_LATCH		TASDEVICE_REG(0x00, 0x00, 0x67)
 /* YM57 */
 #define TAS2573_FCT_OUTPUT_R0		TASDEVICE_REG(0x00, 0x65, 0x74)
@@ -49,18 +51,8 @@ struct tasdev_reg_table {
 #define TAS2573_FCT_STATUS_CTRL		TASDEVICE_REG(0x00, 0x68, 0x74)
 /* YM148 */
 #define TAS2573_FCT_STATUS_BINNING	TASDEVICE_REG(0x00, 0x68, 0x78)
-/* YM510 */
-#define TAS2573_SPK_COIL_TEMPERATURE	TASDEVICE_REG(0x00, 0x75, 0x08)
 /* YM664 */
-#define TAS2573_RE_OUT			TASDEVICE_REG(0x00, 0x7A, 0x18)
-/* YM694 */
-#define TAS2573_A1_OUT			TASDEVICE_REG(0x00, 0x7B, 0x18)
-/* YM695 */
-#define TAS2573_A2_OUT			TASDEVICE_REG(0x00, 0x7B, 0x1C)
-/* YM793 */
-#define TAS2573_EXCURSION_GAIN		TASDEVICE_REG(0x00, 0x7E, 0x3C)
-/* YM800 */
-#define TAS2573_THERMAL_GAIN		TASDEVICE_REG(0x00, 0x7E, 0x58)
+#define TAS2573_FCT_RE_OUT		TASDEVICE_REG(0x00, 0x7A, 0x18)
 /* YM952 */
 #define TAS2573_SILENCE_DETECTED	TASDEVICE_REG(0x00, 0x83, 0x60)
 /* YM954 */
@@ -68,6 +60,14 @@ struct tasdev_reg_table {
 /* YM955 */
 #define TAS2573_SHORTCKT		TASDEVICE_REG(0x00, 0x83, 0x6C)
 
+/* Registers for the realtime (RT) speaker protection data */
+#define TAS2573_SPK_COIL_TEMPERATURE	TASDEVICE_REG(0x65, 0x12, 0x08)
+#define TAS2573_RT_RE_OUT		TASDEVICE_REG(0x65, 0x17, 0x18)
+#define TAS2573_A1_OUT			TASDEVICE_REG(0x65, 0x18, 0x18)
+#define TAS2573_A2_OUT			TASDEVICE_REG(0x65, 0x18, 0x1C)
+#define TAS2573_EXCURSION_GAIN		TASDEVICE_REG(0x65, 0x1B, 0x3C)
+#define TAS2573_THERMAL_GAIN		TASDEVICE_REG(0x65, 0x1B, 0x58)
+
 /* Register Array for the speaker calibration */
 static const __maybe_unused struct tasdev_reg_entry fct_status_regs[] = {
 	TASDEV_REG_ENTRY_B1(TAS2573_TDM_DET_REG),
@@ -82,7 +82,7 @@ static const __maybe_unused struct tasdev_reg_entry fct_status_regs[] = {
 	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_INV_R0),
 	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_POWERTOT),
 	TASDEV_REG_ENTRY(TAS2573_FCT_OUTPUT_F0),
-	TASDEV_REG_ENTRY(TAS2573_RE_OUT),
+	TASDEV_REG_ENTRY(TAS2573_FCT_RE_OUT),
 };
 
 static const __maybe_unused struct tasdev_reg_table calib_status_map = {
@@ -95,7 +95,7 @@ static const __maybe_unused struct tasdev_reg_table calib_status_map = {
 static const __maybe_unused struct tasdev_reg_entry tas2573_rt_data_regs[] = {
 	TASDEV_REG_ENTRY_B1(TAS2573_TDM_DET_REG),
 	TASDEV_REG_ENTRY(TAS2573_SPK_COIL_TEMPERATURE),
-	TASDEV_REG_ENTRY(TAS2573_RE_OUT),
+	TASDEV_REG_ENTRY(TAS2573_RT_RE_OUT),
 	TASDEV_REG_ENTRY(TAS2573_A1_OUT),
 	TASDEV_REG_ENTRY(TAS2573_A2_OUT),
 	TASDEV_REG_ENTRY(TAS2573_EXCURSION_GAIN),
-- 
2.53.0


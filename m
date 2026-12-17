Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797490189;
	b=u1GdnfhuDbrJAEEghL1iy+udtJmzY0I16DrNVjwRW1y7DRNNhIO7AeSDt8nMaLYFJKDU
	 nKOu+HN6cmPH1WudwW1xuuyo5EHSXYem8sKt2u0jMAf2jOI79dpTxzy+Dt1i+e5xy3LAg
	 10fySv9qZnSXA5zArbxxZE27VlUk6+PaFbBIp08r+3cvb9q0aswa4WyNMMDYBao34PGrK
	 909uDZFzgZ7u2owcZ/xEMydf21AvIontWGjso7W1ABZelw4jJiwSStZCvCQHCl2e5sj0B
	 9x46iRr3vjqmxEwKE8l3WNM/XFWByQKwOXTSM6z13YDiiIlAe0OQqHlYKnUErn6C4Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490189;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9KRxGUI7Zvz1Nzig2al6cUhXvBDra28FS7UeihCJGI4=;
	b=x7ZXaiJ0uMiShkXZlc/ZXrm9PaNV2dwUFgpUUXeT/L15durNiEbyId9Qfl3NxmNkZwHl
	 fhIdK7t3VCbV21Vy+7Te12tDyTbFiFEWA2bwdz1w3OYNbuFlelyAzJFAZlS14Uh/2WTjS
	 CUAduhgyOFAT7tJxlhO7FIJS7lgyO7tGg6O772BOd5cb9wQtnvM81oaw8sWWPUVaMJ1/G
	 HJiPvEoXEkCCsC5/JjrG7rPczPeM0fW3kxOH8CsOD45GuOsaX6KOYpsH2iQQTedBC7I7i
	 +9q5tQvd8pbqA00njMw0Sg4J1Efl+nbBgsTyKKj8v7YeiGZ+kmKieNhjzk19J2I02wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MThX0xFa;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DZbzvWs5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993A3606A31D;
	Thu, 17 Dec 2026 06:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MThX0xFa;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DZbzvWs5
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BH3as1H1486911;
	Thu, 17 Dec 2026 00:49:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=9KRxGUI7Zvz1N
	zig2al6cUhXvBDra28FS7UeihCJGI4=; b=MThX0xFaNindZB2DygSKFxGN5H6+R
	EVlxWydAl6Ulb7Xm0s0kqn8iLUK8pTSopF46GpSxsC+uIdfW/WQwEK7qySzMSM0I
	t9whxABMuH8aFEkSZtkycS/Jlm2Rs+27jp8l+a8JWP3Is0DAg4kyHvrakE+9oAzg
	alyENJd+nGduTlhZ+tJs9it9RXZQHj6aBxm/mlL20d6GxFW/QnPqCgPx8M57X6Aw
	YgDheev7gOWQZ5xok7ViPCOzdc/9oYMRG9XrihHqLbdt01zIxsu1/y8BAGNFXegd
	Pv78zf6kKGZb/+wE679U8R7lyoa5mVzAUDATzWCCgIJRJvR8SuH5QIzYg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jm4gt9qvx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 00:49:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KlV5z82VhPfSEeY9Hch3lKEYiiEopd3mU0NHD+HLBmFNcDUPsVJ3cuBPhpS2r2MTajygzTQQ2E1UevBsszwSP1SrZkNntiVPDtVCn31TH2wvUPY6rxpFibHHiaGmDrfcADLQf//G6fQCArbDwL+qvhht+rbJIB+5WuaQ0Fa/lYTCrPoqy245R2mfPHimbbyOfGjAlIh1+UHTO0VZIT9loDvmMaL9Tjxom3ymlSAdTlspMNfbrbYFVBUP3tDDkRO8OpLNj5RamA+kFRueFXW0/E8pxPx95VSKm4oOUzxeFfKJt/LBn8miKFKi8DzFdWa6oATjiEtBS7la388S4seehQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9KRxGUI7Zvz1Nzig2al6cUhXvBDra28FS7UeihCJGI4=;
 b=xYkt0Z0cN0+jrr1ByKnP/LClFRfRyNlwkWFFfX6/orNmgtPOx00L3LfoCl7eQUNG6qXoMHXJUOZIyg7q6Kidno5qIZB7w8s/zH4NaRBt97D3ZbJ2rkiuTVswcSlXf21lgIlVknXf1pNnUJbpO5Q+gEu5Xmb1ElJP+oiOi5EuZzaKrsmcqaQ1FDUm43GQkIse6x1F3hyHXogcFEMpA8lGJf/MdnE6PUpmWv59gYl2DnmmwqicBxLxDYIuJzQ9OMkLcLwYkH4qG8zufkW1TRd4imG0lmKwZqT4CsZXE7dvknLUaPQyTmyNCO0mm/NjPXY6AO1mcZC9vsNLFVBHHa5H7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9KRxGUI7Zvz1Nzig2al6cUhXvBDra28FS7UeihCJGI4=;
 b=DZbzvWs5pnA0DUoS/9kO7FpZueVqAo8mCieuTh/P1HAF3S4cV0UczikzrFDVSou6Wld+MoraPCR0AiBZRazlzUu+38Zvkc290UBkYep/jA1ca/GQbcS74oprFZHTJtJhtFLShOzVs1GkHgcibak6okdbaO+IIoeiVtbYWUHn5JU=
Received: from CY5PR22CA0068.namprd22.prod.outlook.com (2603:10b6:930:80::11)
 by DS0PR10MB6702.namprd10.prod.outlook.com (2603:10b6:8:132::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 06:49:10 +0000
Received: from PH3PEPF00059616.namprd05.prod.outlook.com
 (2603:10b6:930:80:cafe::66) by CY5PR22CA0068.outlook.office365.com
 (2603:10b6:930:80::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:49:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH3PEPF00059616.mail.protection.outlook.com (10.167.243.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:49:07 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 00:48:15 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 00:48:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 00:48:14 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH6m7cl1882252;
	Thu, 17 Dec 2026 00:48:08 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v3] ASoC: sdca: enforce platform_max in sdca_asoc_q78_put_volsw
Date: Thu, 17 Dec 2026 12:17:58 +0530
Message-ID: <20261217064758.6933-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH3PEPF00059616:EE_|DS0PR10MB6702:EE_
X-MS-Office365-Filtering-Correlation-Id: a0d9d13f-8c4b-4abf-73f3-08df5c09d929
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|10067099003|261102130727099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	SZwaivfjg/Wa9hn+6ov0NS9KCtVIlBp9vMGFLom6it/0/g/DdqklnA2cG0Vcsb4s36rXozXjdwny1VN0wHNRWdulLHIwVkb2GsSWCsHgpTiLBLs5GoxLHQLxHAyF4H9CA6JZvH36u7u42p4AhHMhAz0sKH1FIu2VVsqWf3Cy4Zu4QSr3wLlyry9GUAKPFG8/wMaK+G7sMwphYvQFmABvA8akOUqTyvFt00PBcJBGzGLftYvlhWp8UQ7W+KSAIuZ55/9OF3+UjG09zGvE6jlfJ4Zrr0enVLfjXJJM3M0TqNibR0hbdL5jqMo7eUhZID9jIssAruELSWQlcA88HktoXYPLsD9UZG/+/HzEOlo4fnDD5xALjhtti2aqFRQq+/0t8ld8QjiLqrAFgg/aY3+WXWBP21rvUK/p+iejkND1epl2sf3p7Hp26L8pMvVcm4VSBDej4M7Mo5oKpWtQUt/qVu+uoI8VW7kRSdQiqObdIJ3lZ6X1OfRiThEoiFcofjJat7FPVRNI7rAnbRKWmtZXfUYecI9DJ9lbKn94M9/cfzT7PY6oPeXaou5B/qlqYAM6ppQlUPohuV6ulIVuoIhqgW9teG+XFoR7SvmdJ4D2+dvrDoijwmFbuE1AifWroanyqCrEEG3Q/lEb45kYpH6IS0ulAdYV9MWtXMGc9jWuxd7PCatOu9tPfR8d6yjiYsjU
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(10067099003)(261102130727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261026121527099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XvwSmqslTLzkJdn+zY7pxiB/bhotrwL/Vn7s3tfDcV4xYz6HL2SC2xvHZoIQNo3ps6sRvLPn0jkcEwjUxmMBlCf5IaypNdXWOo+DHkeXD9cvNZCCN1SrWPF8OBXeB2eDy50PCqWRhyFki24tH/G7t3pLXFdtqdALA6iNH3/uNkI/uOiNNmNEVncYgs6LlONk9TjILUkx4yV+3YTW0YAoP1qM2KKEtz+KZlj4tme54Hl3ZNCAKgPP5nbIdEzrzSSfa3ajnWMMN3VvGLk3RiyC+vCrSpYQVxThhPBd7SEdq4aKRYu5ar7Qc0Pt070uIDrhWgqhVIFf01g/aorx8sFi8f3dHhduIWZHEV8Dw7/Kh+X1tHYCdngcRX5vnaaA0w8QRq+wb/S+p8Q3WZSg5VIP3A24rrVWXU45orS/9dycPiIXfFWfD9fiSaVtYu7krp49
X-Exchange-RoutingPolicyChecked:
	Dy5KPOkfM3G72VEzZsMAcR72QJ3K+7+XMMRc+VGbeCUOp/N7SS6xZFmpK6M48RNPAqaQcCjzFoQUflSkZQa32VX9PcAeAeMgMdglbmzmMKJBfeMPjCYHSUaujgXg1vWZxNgi5GXWdHTK96XB4sQkj1UHsQWL8uz7FVhBoc8K6h+SGXQPbqXpE4vK+tsixbVfbnUn9Yi9HlpRuVXxgV8dX0t6hLG1yKWaLNrDy/T6a+2iD/rjvsL/dAhlFELCXxyhRbReQxhvLGAYf4ot6RjSQWNxNVd+TQU6MczNhhirPeHThvCi7KXchzI8TsLuZMGLKKKAfuzsrauB02t6DqZF/Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:49:07.6672
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0d9d13f-8c4b-4abf-73f3-08df5c09d929
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF00059616.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6702
X-Proofpoint-ORIG-GUID: YylLVU1XpT_ATsAwlXlS5qDxGOQ8C4oA
X-Proofpoint-GUID: YylLVU1XpT_ATsAwlXlS5qDxGOQ8C4oA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX/+fY+JcZswT2
 HRqIrtA2IxR2HZFyxNzhwDpEM6fGM3w1uQ4tbvAo4TtVetAAdZw6+SBhAE27kyA0SuajU251rG9
 suPKsblE+4ZTFXJaoHXzH7Cyto7CvJ0exWgEqn1aozEGsveco4IvscS21geasRB7+VdvNV3O6/L
 N/p5U3qgXbuxK4gwHmjckQ3ai7L6sKtBUAMokBifQ8XY9rPtCZSkDUlyxsI46zpQ3vfKFW0qAfl
 ls7m9aEQ8lsgaSIKxZPq799IfajBVjQyFeCvPdEHGtwwELy6KYLf+7zs7tZhCyUsjKlptR4IVyo
 KF18PQ+P/EQkLH4Loqe8ACNrT0aBCWgy81yafNvdSxrETxrxMR5XON+qE/FweSDPkeGWA+MHTmG
 6I8BO6nPkhBsvlT0XU9BtuEO2yc2T/0JB1XgOdKraJyWy4g3DRkaja6wqQadMwxG194A8uUAekj
 jxf9tkt6JzW3Y1tkmSQ==
X-Authority-Analysis: v=2.4 cv=ANlVMUku c=1 sm=1 tr=0 ts=6b2385ea cx=c_pps
 a=yJkyEzHMNmsTB3XYPV+H7A==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=PzN5HmmxgAniuScTWsYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1byc7z30q9Yr
 kOC60jIqA2XfFnok9pBOhvn1MF9qqX0KCw8hjUs0dcXb43e2G9upCIAEEDe82eWJRPIM70wpwOR
 HPfmqRga4CQKVS64yQaCIgPwVJNDMvM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

sdca_asoc_q78_put_volsw() validates mixer writes against the
full hardware range (mc->max - mc->min) but never checks
mc->platform_max, so a machine-driver cap set via
snd_soc_limit_volume() can be bypassed if raw ioctl is used
skipping the .info callbacks. So add this check to return error.

Add the same guard that soc_mixer_valid_ctl() already applies in
snd_soc_put_volsw() - platform_max == 0 means not set, skip
the check so there is no behaviour change for controls that do not
use snd_soc_limit_volume().

The check is placed in sdca_asoc_q78_put_volsw() rather than
q78_write() so that validation is done on the long integer values
from ucontrol before they are narrowed to int. This also ensures
both channels of a stereo control are validated before either
register is written, avoiding a partial update if the second
channel is out of range.

Fixes: 501efdcb3b3a ("ASoC: SDCA: Pull the Q7.8 volume helpers out of soc-ops")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
changes since v2:
- add q78_validate() helper; move all validation before register writes

changes since v1:
- moved the check to caller function sdca_asoc_q78_put_volsw
  and check both channel for stereo control.
- add Fixes tag
---
 sound/soc/sdca/sdca_asoc.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index 1e69156ed..6df946eb0 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -855,6 +855,15 @@ int sdca_asoc_populate_dapm(struct device *dev, struct sdca_function_data *funct
 }
 EXPORT_SYMBOL_NS(sdca_asoc_populate_dapm, "SND_SOC_SDCA");
 
+static bool q78_validate(struct soc_mixer_control *mc, const long val)
+{
+	if (val < 0 || val > mc->max - mc->min)
+		return false;
+	if (mc->platform_max && val > mc->platform_max)
+		return false;
+	return true;
+}
+
 static int q78_write(struct snd_soc_component *component,
 		     struct soc_mixer_control *mc,
 		     unsigned int reg, const int val)
@@ -862,9 +871,6 @@ static int q78_write(struct snd_soc_component *component,
 	unsigned int mask = GENMASK(mc->sign_bit, 0);
 	unsigned int reg_val;
 
-	if (val < 0 || val > mc->max - mc->min)
-		return -EINVAL;
-
 	reg_val = (val + mc->min) * mc->shift;
 
 	return snd_soc_component_update_bits(component, reg, mask, reg_val);
@@ -877,6 +883,12 @@ int sdca_asoc_q78_put_volsw(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	int ret;
 
+	if (!q78_validate(mc, ucontrol->value.integer.value[0]))
+		return -EINVAL;
+	if (snd_soc_volsw_is_stereo(mc) &&
+	    !q78_validate(mc, ucontrol->value.integer.value[1]))
+		return -EINVAL;
+
 	ret = q78_write(component, mc, mc->reg, ucontrol->value.integer.value[0]);
 	if (ret < 0)
 		return ret;
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818173;
	b=1y5ynOFH4eiiSuBdLX7nes3p3bbqLNr5AbqUFVroOqeDFwdn89OeV6IcH2TSxf/X/3wl
	 auPg0a4vJY8HU1zdyBFEoTBydCvVOTRxPv7VbWeyuOoDwcS5C7MkzfSgxFfsSULKnPN9Z
	 9kLxHWBCrqJYE4clKflPHpXPD6unN50JlIfgjcUihpqmncO5cKiO/tz8ykgS1BT3uw7Lw
	 hDlaaVWUYzfNETjeLKqBJgMFAUpZV2jELWjvCECTcKimKF+sGby6LZKUCFjMx0b73rO/B
	 FDFIPUSe+qI1748MKrBQBOV6pJTwpNc6i7gimbeOoyXdda9WOtSmoNWMBGpEkq6iXiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818173;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2atyMtjACLXzRU29rkieC/sFRXcxv1mCbJW5JBadAH4=;
	b=rF5gbrebqnCvV1VNeIpB8vGg3KSaHLxC98fdsnSRbzO5SGOx/THZjaiiRgIbvgWu3YDY
	 IQsUeH3o5SmM9m9cX5ltu8CKfGj6MqOkTvpVBkRNbuAFaOuoOdW3Wxe0dTRNtZos59r8x
	 e9STYBRkHB9Emo9S04OjfuHZp1A6ritdCB/rRcoj5F1e3Zr9HaJ0K2Ut76NUrPP0EF3zv
	 BYLfPSbpNLefjixp1SlqPKOE9nWZCJVDyMs94ag0vqmMSU2xmHYKliA4hNsxW7AUpLlcb
	 LrLgkOPeLpajtL3P6VkU/cyVETO/L68D8mwDiLvYG1W8m9lN//7MhacM6IO0QIDunAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="kt/VXPXR";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=UiYYkirw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59659606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kt/VXPXR;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=UiYYkirw
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUFiW193480;
	Wed, 9 Dec 2026 06:09:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=2atyMtjACLXzR
	U29rkieC/sFRXcxv1mCbJW5JBadAH4=; b=kt/VXPXRh630v347CbYgmUpjammLW
	7Ltq1az0o77f4LeVIhvLIMNZhIev11mXA3usgtXwzB9PsyIawX/6u3O63HRwoVrL
	jwuR5qxSCvw5uJe9x9MAnMtJPVZOu1hv2wSruIAbfqGcJjZv0CT9olktGqLmgjSV
	Ffzw8bEfMQpt9Sd8lgKPN9hSFhpy/d44lw+/Rk3jjJcdYWrE4PBPx4ydxfQJj70i
	4d2KuYsDX2vFOVkaU9ysX5lk8bNosDiMuV7MIvfoMvHXpT4teXSadKMPggoQDmIQ
	BMgYohdJlsebWtqM+sGxDUY87tDGtOpdEEtEz6oyNPZ2XIti5YC13J82w==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012056.outbound.protection.outlook.com [40.93.195.56])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jetd23m7m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:09:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j8iuAwtqXn8KV4J7j3VM7+uEr2jabEsYMw0DSxJKoUp8zAA7jEGgCz+rLp3qrekoIIS8hXEB3BJpGglkgGGq2jQCupGyMQQYeofpORvx7WAWb0ENkNIq1ZH9cefs4vSaXrREOUg5YTEUjgZIRpZbxjplWdpymQ/cFcgcRsfX5piv4pEBTGU8mIXwwElSO9CXRc3L3h+qg5MeV+unxtQoNnScqbs91km92WAnM+EMJzbgjTYDDUyTG1dGNcs+BzArHE4KjHO5Y/oBabTbUnlSCBWlATnNyV4QLPPg045Bt5jxJr9xiFG4Z/M8SNc+19mt/l2mRwh+KS+o9LbfAXX/jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2atyMtjACLXzRU29rkieC/sFRXcxv1mCbJW5JBadAH4=;
 b=VdSx5gxW2xl5/LvBm/kPs7vCWCW45V9oeTdTAi80bDuL6JP8JfyWpnF0+BzlR7yNpfcSH8vcWtJUDXIHlY0xW9l4ogHcO+LvrQFo7Q+c/9dOoqmc49TyHrEP6KUdXHAy7D5a0L0UmGwOKOPGMnZ+/Rm9GRUf9Ag0Aj9McOnJURn0tlfWcYulTT7YM9n120T1IrK/Ul63iyVqyt4E5P/hvKtHqrlsWV+9j+rq11lDSRVrKlbqx7+GrbHe0CtXxgwHL9R1GNQuggyumZanq2cYMVRtdF0pq0LM1bE2o7SMPUAL2iKxM1Ld40xDbpNLLhXpsWCmRykOlyZwCRWkYlKhtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2atyMtjACLXzRU29rkieC/sFRXcxv1mCbJW5JBadAH4=;
 b=UiYYkirwvKkrmN5dQqg0F6kw8SQOBC3l6oBNsgQF6evViBuIh3o5dQm+T6VFlAIOtLQMOhM39N/qcoSbtR4L5N/ZmxnuGoNAodqn38kKXB1afKmWiM+I4lEJlZYesCUSOLAKN6cvCyJmDqvAMa8Kn4uuFE8bnndbzfv57nNowcQ=
Received: from DM2PR05CA0005.namprd05.prod.outlook.com (2603:10b6:5:386::20)
 by PH8PR10MB6339.namprd10.prod.outlook.com (2603:10b6:510:1ce::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:09:09 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:5:386:cafe::32) by DM2PR05CA0005.outlook.office365.com
 (2603:10b6:5:386::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:09:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 9 Dec 2026 12:09:08 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 06:08:53 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 06:08:53 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 06:08:52 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.161.194])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9C8mTQ3202170;
	Wed, 9 Dec 2026 06:08:48 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: tas2781: Fix wrong config count used in fw header parsing
Date: Wed, 9 Dec 2026 20:08:43 +0800
Message-ID: <20261209120843.810-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|PH8PR10MB6339:EE_
X-MS-Office365-Filtering-Correlation-Id: c667921d-8c11-44e8-d195-08df55ed3aad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|6133799003|10067099003|18002099003|261021123027099003|261021121427099003|56012099006|261102123227099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	PdeX8uTJKkaJyt/g81JhqM3xtbf37pZBVnp7YB3bUUNlXMvti0+cBT6OUOE8ecRdvYiszZgq8dSL3iPMN5Pl41Cbxn86p9PlgB1jlqQRDcZLWbE0R52RE0DeW6tzZu/CApvKOIdMOUM6joNRKX4rNvMJX1MfXmdz9lLrzzh5AhqQU9MLqNQWpZPeDHnDkXyAWm+P2OgGxL+pdZvDdl0BQZK0dh5QNuDSaIm+WnmHaSh+Bf/dIseloUJNV85ond5HMajVNV7QjL7wX7FNRiLGV+2+b+AuZDUUBLGLcmLQbUE+VPoz7Qa3cVTP0DTnB7p4qhEyCerPgk4bxwazO/HwfLjm81GzEjjEb/BiiML07c95pPAmzTznnu+98TKxekZvusmMqhnVdAeHNiRJHUVb6W8FsyRm9Ia1LNUHoill3xILDlw5yCehsAnURqH2Usww9GQEoLxMAc2d+UwYER0zWd/dZOzYocehRzZnSs76d83hZUNyHQMha7C0Jo0MqXN35aOWzQhAdqCV0sbK8b1uwCQsQAGi6QgUO1NGF1Z3e3040ff8IY1Bb8CuUgK2ofqZBFiDcY40zp9fasByjaokm1MlXdqPSgqA5bPM6XP0Vr84s7++Jy6NEwRe5AGnXHCq4it+I4Pg3uwgvkuk4JDLSGoOOtE8dmWAPskpNIZCS/YnyiF1VeHK/W3OvoZX/ShKiGVDgHnwR47l5jCW/kYRFg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(6133799003)(10067099003)(18002099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BT0pxRIDaEK9jvNKsas92drzIF2/GR7DlHBhjcCDuR/iWpsdwrV1gQVh9x9buy8mn0lvL3ylZXkYgooewae//Gv0CZDrozR3Kq2/w5pfZzWAr8w9x3b6YRbsg30NVf2sydeNmbN+dS5+reHhoxnXrHcF8VAnDqMt1Xb97WiRqvhP42Y7CtNv4VwQOGvDlElzg14WRkIn6RWzdHg6meBCpFZERJkL7wW1rICIZ0eVwt4jaT5FeNwhwjFx5H0UsxjkDuTlgluTDfy8ato2Lx4FDHzFDs9ZLWa4Q2GaZZZgyC3iNce+A4kDyoMf/Qx0M4hMSEPJHjCn+5+uwGPCQhhlPMuyqeSTJRxwzwjgLv28KpXdgCvctUp8T88NsgwnAUm73YqAl4UWt7UsPuGrP7esu1pvX+MsPnIdNsqhav1U5bHJOQgaN60nAQ5uOFMrSXVq
X-Exchange-RoutingPolicyChecked:
	BetndDoYz3TTd5asYIM9aHJ8yDKlJMZmIXckN38mGZj13pKgCc47+I3N9wWpkpEeBID72pbOMOmDbqLZSGUuleXQWZpBz+IiiLutEzKA5fTnXuvQNvx4d17YGXmxLo36wHTN3OeD5TLvCBS25uce2GmEwq3isLrz5ymiqAyvP5hT/AEeLGEmzW+sI1e/w8HzxwEcbMmTBDOT5O6e6Zg3ohlMEtrEKbMhMVpLKnP/liGoYCcG61YICdbU8Kp0jr0EPvPTirheIvn8mdNqJTV8Wia25zLUxrA5oBKRvRSznearQKgTCc3VzcMfMfF07fUPcmcwvu0gvwTptCzeRJzIGw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:09:08.9001
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c667921d-8c11-44e8-d195-08df55ed3aad
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6339
X-Authority-Analysis: v=2.4 cv=TtRzFzXh c=1 sm=1 tr=0 ts=6b1944ec cx=c_pps
 a=3QgNZYwUpJBVNtkd9Eusrg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=klDt_TJCIWoQsB_xhAsA:9
X-Proofpoint-ORIG-GUID: tFU0or6g0L398FnLgXFMuN0QvfpqePaC
X-Proofpoint-GUID: tFU0or6g0L398FnLgXFMuN0QvfpqePaC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NSBTYWx0ZWRfX2kP1mz0KlbDA
 Ig/Vkb5VqUZKXiPcRsx8IyOC5wHBztPAJiDMIeyxaUi4LB43mRVcnTcDENNYksh5TwVQsSsqAQt
 Ibi2LHVsZ9Dmi/EEvY5mmmMc/efA8BWgFxN/bSSMjflxXp09PiWL6h46Uf4ys2IBPbFFFn34zN1
 TfgdA/CsEuCr7onG4wpcbJ3pWfyCrWW20PCHZQoii5LtNNyRHYpCv7On4FUD0gXpVOIczS0p9rA
 DhKeyXqP5voSxJx5vsDNTUfLbRYT5pMJmBPLJdIUMQsS8fN+LUsxyASGGalMOXt3LnCYbzviRrB
 RoWTLUJREU0+Xlk+tF5scW6O7Y21oIOwbLmD2eyMbK7+MBxuRxxNSKN8S0s1pYCuEnpb03CvUX3
 NzB4i6N/wayF6xVAwu3o5AYxb6aYsC7g3rwGDtq/8F/7RZXfogYzixsHucBnd9vbWcjBoLj60Kw
 dZ43Zj4sdXP5h9322Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NSBTYWx0ZWRfX5TJzsidSFseu
 BB1EpR9JjvFxqVLIXQxTrWsf2gpeDKNmQ87ZIVVeanAw8Rc1mqSQ8JwgPY0/HUyb+JjLfsQ5U4b
 8MqnqpviPieQ6c6aHsBqTpgThcSiYdU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090045

fw_parse_variable_header_kernel() iterates over tas_fmw->configs[] but
bounds the loop by tas_fmw->nr_programs. This causes out-of-bounds reads
when nr_programs exceeds nr_configurations, and leaves cfg_size
uninitialized when it is smaller. The offset adjustment for skipped
configs makes the same error.

Fixes: 915f5eadebd2 ("ASoC: tas2781: firmware lib")
Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
v1:
 - Replace nr_programs with nr_configurations in both expressions.
---
 sound/soc/codecs/tas2781-fmwlib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index f5ac082e07f3..8672827cba83 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -880,14 +880,14 @@ static int fw_parse_variable_header_kernel(
 		goto out;
 	}
 
-	for (i = 0; i < tas_fmw->nr_programs; i++) {
+	for (i = 0; i < tas_fmw->nr_configurations; i++) {
 		config = &(tas_fmw->configs[i]);
 		config->cfg_size = get_unaligned_be32(&buf[offset]);
 		offset += 4;
 	}
 
 	/* Skip the unused configs */
-	offset += 4 * (max_confs - tas_fmw->nr_programs);
+	offset += 4 * (max_confs - tas_fmw->nr_configurations);
 
 out:
 	return offset;
-- 
2.53.0


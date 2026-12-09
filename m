Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816934;
	b=q514A9I3CTYD2fi+Y+mmBF/NqOqyNUYsDXcBps31GQY932ACG0IiROGhfb6O2fsvLmTG
	 dws0WE3p8uoLGI+OI5cGuGDdY0GdoGHlZu4go6hLVuY5mH8F6cmW6G8UREpjOvVCwkbxY
	 IRUQNy5CKsyu5dCj7UkbQnXpp3y7kR4orI4BAv2Jxyd4bv3EX+79M9OsVGklqkqmJ2nTP
	 jSmsjk9Btzt1GumugOy30Lyh0fonKoaKv4aZq4nwikJVoQO5CH46G07GCluK8/tAC6ZoF
	 suiz97oCHWCeHEnyYYRJRLMYRNSug4V4oC/Fe0lnXCZZjppNP/09iM7Ab9Lfc/m7tdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=aodOe4gQWatppb5ilCJtXp9aEsxgWtfNzVbrHsNEgHA=;
	b=npmU4KKBDJtIlLEAuKSmkxESKJnfQvCRuIF3LCy/JK7vjVNmf9ng4ppwVLlMQud7IKSI
	 Gp495vM4SOV/vOCIISf8mnRsb+DsuxCRVZ3OyZ1Y2cz2697ZJrOiF+SldKcWHsINoSR+l
	 8jmv6a+4naA7XHXSgr3CKT4eaBYZk5ZS8Ps7MmI9yjyFS+5/Q0n/pz36gOPMSWizfOrz1
	 /uGTI5wL4vVI/kV3e+Q/5S71in3mpoyV/oSWnoYbGC8pDjfO3J0n7mZmngOi447EUwky9
	 5r2LpV97beryEHkAfUv1kxLpjv0F6phxxXe9PAFOdcnHOqJRr3N1dMU3uS3vRmSzubg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=H4b2GAzP;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bi8LjZy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFC6606A31D;
	Wed,  9 Dec 2026 11:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=H4b2GAzP;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bi8LjZy6
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B99sRSD734768;
	Wed, 9 Dec 2026 05:48:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=aodOe4gQWatppb5i
	lCJtXp9aEsxgWtfNzVbrHsNEgHA=; b=H4b2GAzPqbc95txv3y472t7fckMM0jl0
	VfOC88aTqMKyivVLoZFrfZl2pIH/55jg6zZB6Fk999SDc0CsSi6js+QWM4B+DYy9
	BKOOtbexRSPzOIlMT5xz62P8Z8RMOsfLd3zZafw2g11w43oAzU+cyJ8Oq5QxSYIq
	nNil/sb5nhMxOheCygbE/2QVLTVzOpdxSJ4S0nDZQwnoOqw+Nm6c0mYOS1w4LRD9
	jRK8hrciPh+4E9s6GybcIgScZzQ0pwWWVCf81Kjwwy8Gbj+4mMUpPkDay+JW8kVO
	Hq5ETFQ4c+2vdYR1jd73WwnBO/ioui+hi+QNjqSMjdUsH4gGa0STBA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022109.outbound.protection.outlook.com [52.101.53.109])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x2vf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 05:48:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Po0BQJJCFmZmPrVhzrTd0F9ftxWE5ojCSzoP4NQWup4V0PxhMyHoTEj2NEnDHLEZnfKDN6FEbJt6cfk5xinSXINW1stMVQZ+d1K3sL9V6EEbVEt/Pr02OIVuWYD2KWDJdBkYP03Em+6lsnFypSkHH1MpKUl3yFG6lTfieftNZ6aw+3WzQ/bQ62b+XIgf+XEeX8gQBocI2liYPhTbqJt2G00HQ7wjVibBYfxjU2o+82oVkUu7z6i+PGw/oA1ZTAZA3TneCV4fS7YhqA6QmurD6rB3JMWQlJkeovCPdKk1JfAqYLsI3OrKaFE9E/49+/wZ9R+OD1+uAdQT0GemtICSsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aodOe4gQWatppb5ilCJtXp9aEsxgWtfNzVbrHsNEgHA=;
 b=wUZvyVUHwcheCPQIkCHl19sq9lHPTrdKhph6vcjQcVJMqSNqjJA+YA4sIViiW2DHS6arv6kFa4cV2c4OkwiWEWw1Xs5TU4KNtKDrXZknii9ONZkcTCpi9ue0Oa9b8+bKf0qrNn8SNmQJJZ74AammTObTRxtRRkT5R4B7HadeHlpU/2aRpi5dYJF4qb/udajKCd7plehhJChxXLZEmekPOHC0c+XnuzEWHDMkol0HnnDtu3uAdlx9V/rz6yNzRMvzTH0IVZmAZIrVBa/K+5jhP8tDxymKXlLwr3tmB4uWvbpwoHfMZI5WJ+nsp4JLP6Ds/kzCz6+9f9Xgub4qjhMNdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aodOe4gQWatppb5ilCJtXp9aEsxgWtfNzVbrHsNEgHA=;
 b=bi8LjZy6tm13jh9TEPN6I2pH7oWxG6hJXb7ImJr2MALaRVpe2ZLXtT1pe2anz6k0dElF+GZYrZ0UjP1wGvAdQx7jVZ6gAA7YyneEeTpPlKAbhXoR/riAqnQYhbCLS5uIp9Wdu1f9CWJoIFh2b0Eieh7hUmAS9qOktDfEIqqFOl8=
Received: from LV3P220CA0029.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:234::8)
 by DM6PR19MB3977.namprd19.prod.outlook.com (2603:10b6:5:248::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:48:44 +0000
Received: from BN7PEPF00000097.namprd03.prod.outlook.com
 (2603:10b6:408:234:cafe::46) by LV3P220CA0029.outlook.office365.com
 (2603:10b6:408:234::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 11:48:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF00000097.mail.protection.outlook.com (10.167.245.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:48:42 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 6FFF6406543;
	Wed,  9 Dec 2026 11:48:41 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 55DDB820273;
	Wed,  9 Dec 2026 11:48:41 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH RESEND] firmware: cs_dsp: Split coeff block header and footer into separate structs
Date: Wed,  9 Dec 2026 11:48:41 +0000
Message-ID: <20261209114841.1379634-1-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000097:EE_|DM6PR19MB3977:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 006de169-c6c7-4216-77ff-08df55ea5fa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|61400799027|36860700016|23010399003|82310400026|16102099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261102130727099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	E5HxHAW0EHK1YQf5uKsuKckq3gBfzHPEQh3CW2ceHjhX9KYEgRKLfgHecXrDrC04pE9q04bDXdPbz79pFXufWvr70rBJ8GRC60gO8NlfjD+gf5BzEGNr1SSCq1ASVvJ6e9h9FmAoWmfbYBgIaSBZKYpKCliKzSG7UNc08CA5Yb2OWqsMtNndQjiKkZZzeCCE4Dq1FZcj+E4d5TuI3gFM5i8rFR4jYpRYBm7JLGyxa4NfZyKK5dz2+82I4O5SiWsoHpGdp16Ka02jueaS6tVQV0i/JQHxj2OvmBvM35Yh0wCSwBk3meRzoMPAPn7RUtVzpUUvFhjDwzvpDd2snK1wOZmo4PaJiWUvIm4tCjh7XQxYq0EUENW2ADP4WEYELcX2DhNyqby66jo9HrMeRio53XDC8QZPkQ7h4D+5qWzBbSON9mS5V1cWm3ijHUG+PgRMSIUwue+TLY88QdbstRg9BtymxZxSTvNbcxrMsMTHS9GiZ301LDNJy6DgRNe/RjcmijVhbOhDpnk0TdvcLJaNziu42K1bZ4XfNkm29GjU4SlQTduSHkkTOgI21KYCfV3HjTGZLJu2+wh84QBctQ1w6UTSFlMkfqhHnXmYzH3d/KHaw81pOKnOZSCExZLxUy3VV/C0xJayNJeoeWlurUx3FL8Nhdi35PJRiR93Nv3iF9zw1pFN1W0xse+EN2tRJ362HayJM86Rt9CaWSHSJpWZ8g==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(61400799027)(36860700016)(23010399003)(82310400026)(16102099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wOktrqmQCtyxa5+1kLaYQK0Q7bs9W/ole9Z8jJo7XuOTJcctnumiJZCTwZ7PffbfrX8BfHyXT+g77sLWkNFGbUm/w4oNjZPvo0Zmviegl/tpIh7R/QxW16qbNtAlDWuwSaxS+exn7D13FCJXVWXwgwqucR+nl6yzzcB0QcJw9lS5xQ9NoKfKbHJQVth6u3wz1j97t24ja3RPoJYn9/qvhgOIfTtoiwEjH/XMF63rYSQS+TdfsqJ+TexkL35roQFtGoMnrNNBmlh80bYJQV++Rv5m8ox6DQZuQjMRvTvVA7H6dckM77Nd+qwF8if5S/i0L2w8sZiE/roKGpU+GUy/JR+b6TXYmeOiVQ8MEi9cbqy3Bz9Hn67+ME3P0yIHCM4Dp7vX6fXzKoS8pZmN+5K/LEZVXzQIYE+a+tku1A51mDMDgYPz4d6ZqwEaVPBbxhdj
X-Exchange-RoutingPolicyChecked:
	owKJT7snS3jfjjgCAyiogcCwMHGuwlSDU42/Tf7nEUqf7RXjbSHPqQvsA2buq5sFqL2UXBNh9MfelnfXgYaS0A5Rn5Ol3wk/qDm/h38a7EvYNjefjYO/ZMKQIQUEFTa5dKB9TFPHJqecjLKtrUQYhjp37fTARLeVYpLKWaLnC/XLplFftZ/g5aZkOxuey4BrIXeeamI1ytmicC1EbILRRzTacJAGzPYKF+x2jz04f/Ak7zOm9madYQCqiUiI6Ivaf9jL2162aEx2DiOFtmw9Ppbb/oAntNkMr8ho8KYUdVQF3B+BOPnsygWHnBEzuB0Ue30r3rEziEhQzZiCY2P6ig==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:48:42.3088
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 006de169-c6c7-4216-77ff-08df55ea5fa5
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF00000097.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR19MB3977
X-Proofpoint-GUID: bfYbLc2rLxxdT0T8wJtzQAcSxx4knpmz
X-Proofpoint-ORIG-GUID: bfYbLc2rLxxdT0T8wJtzQAcSxx4knpmz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXzmOpc2hchI0Z
 WY62n7Wzt549n+l7/rJ6X3yVab6t9hcvp9k4bOisQP99fsiyz3ELGePc1N6TG85biO5nTcvw/0h
 u1tt3dVu1qf6qMtB69atrui64Oe7Xv8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX7cVQa3DkoUcy
 HZ+BNmHVFE4cLqpKfYGYGdJ/xTMTW9nwHEPJix272xA5+R0iHuyNWmUZAe7YX33JSsMKefT5HVJ
 DTxbPhGYkPLja/s6RatElourkqTTkHNKfFVUiJs3PanzJKVF1D0FQ0Jqz3B1CpVc8g2sfJSLiN8
 YSCGHHfhtJDPmUP5A7oIAj7XGTX/tqQTT5OswKC85QXDLjyIKOAgkG7wiNRpSeJySGDkM7hBOgJ
 5MdsG4K3WW24l87akPEV7l1zNYO+0FjUoYsldYRPPuGuMrZ/vT6MjINiE3lkqTwuJE7URhanGDK
 GzliecsGGsYVsM62CfobtHoZTcILb0A1yamwm7bxQBC1ac5CtHIJJHxvSXjb8JtKslcVZrY/QAZ
 s0rkmb2OlKga7bcdsfEe1jxRc7lUqsHoepMppg1yyxfoHKkLrPdAnTRJlJQISD4sqmf7KsbxhIp
 3HCAf+2WSL5BtvPrWbw==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b194022 cx=c_pps
 a=6F94oOURzF2eRzo8dv3KRA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=Atcgc0xueBhcnfYaGjoA:9
X-Proofpoint-Spam-Reason: safe

Define separate structs for the coefficient block header and footer fields
that are common across V1, V2 and V3 wmfw formats.

On all wmfw formats the coefficient block entry consists of:

 - a block header
 - name strings
 - other entry data

The name strings are fixed-length arrays in V1 but variable-length from
V2 onwards. The block header and all the data after the names are the
same for all versions, but the data after the names is only at a fixed
offset on V1.

Originally struct wmfw_adsp_coeff_data contained the entire three parts
for a V1 coefficient block. The code was re-using this struct for V2+ for
the header entries only, so it makes more sense to move these into their
own struct.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
Resending so it goes to the correct maintainer this time.

 drivers/firmware/cirrus/cs_dsp.c              | 55 ++++++++++---------
 .../firmware/cirrus/test/cs_dsp_mock_wmfw.c   | 30 ++++++----
 .../cirrus/test/cs_dsp_test_wmfw_error.c      | 20 ++++---
 include/linux/firmware/cirrus/wmfw.h          | 16 ++++--
 4 files changed, 67 insertions(+), 54 deletions(-)

diff --git a/drivers/firmware/cirrus/cs_dsp.c b/drivers/firmware/cirrus/cs_dsp.c
index bb8e7c70ea49..75fa790749f7 100644
--- a/drivers/firmware/cirrus/cs_dsp.c
+++ b/drivers/firmware/cirrus/cs_dsp.c
@@ -1284,45 +1284,44 @@ static int cs_dsp_coeff_parse_coeff(struct cs_dsp *dsp,
 				    unsigned int pos,
 				    struct cs_dsp_coeff_parsed_coeff *blk)
 {
-	const struct wmfw_adsp_coeff_data *raw;
+	const struct wmfw_adsp_coeff_data_hdr *hdr;
+	const struct wmfw_adsp_v1_coeff_data_strings *v1_str;
+	const struct wmfw_adsp_coeff_data_ftr *footer;
 	unsigned int data_len = le32_to_cpu(region->len);
 	unsigned int blk_len, blk_end_pos;
 	const u8 *tmp;
 
-	raw = (const struct wmfw_adsp_coeff_data *)&region->data[pos];
-	if (sizeof(raw->hdr) > (data_len - pos))
+	hdr = (const struct wmfw_adsp_coeff_data_hdr *)&region->data[pos];
+	if (sizeof(*hdr) > (data_len - pos))
 		return -EOVERFLOW;
 
-	blk_len = le32_to_cpu(raw->hdr.size);
+	blk_len = le32_to_cpu(hdr->size);
 	if (blk_len > S32_MAX)
 		return -EOVERFLOW;
 
-	if (blk_len > (data_len - pos - sizeof(raw->hdr)))
+	if (blk_len > (data_len - pos - sizeof(*hdr)))
 		return -EOVERFLOW;
 
-	blk_end_pos = pos + sizeof(raw->hdr) + blk_len;
+	blk_end_pos = pos + sizeof(*hdr) + blk_len;
 
-	blk->offset = le16_to_cpu(raw->hdr.offset);
-	blk->mem_type = le16_to_cpu(raw->hdr.type);
+	blk->offset = le16_to_cpu(hdr->offset);
+	blk->mem_type = le16_to_cpu(hdr->type);
 
-	static_assert(sizeof(blk->ctl_type) >= sizeof(raw->ctl_type));
-	static_assert(sizeof(blk->flags) >= sizeof(raw->flags));
+	pos += sizeof(*hdr);
+	tmp = &region->data[pos];
 
 	switch (dsp->wmfw_ver) {
 	case 0:
 	case 1:
-		if (sizeof(*raw) > (data_len - pos))
+		v1_str = (const struct wmfw_adsp_v1_coeff_data_strings *)tmp;
+		if (sizeof(*v1_str) > (data_len - pos))
 			return -EOVERFLOW;
 
-		blk->name = raw->name;
-		blk->name_len = (u16)strnlen(raw->name, ARRAY_SIZE(raw->name));
-		blk->ctl_type = le16_to_cpu(raw->ctl_type);
-		blk->flags = le16_to_cpu(raw->flags);
-		blk->len = le32_to_cpu(raw->len);
+		blk->name = v1_str->name;
+		blk->name_len = (u16)strnlen(v1_str->name, ARRAY_SIZE(v1_str->name));
+		pos += sizeof(*v1_str);
 		break;
 	default:
-		pos += sizeof(raw->hdr);
-		tmp = &region->data[pos];
 		blk->name_len = cs_dsp_coeff_parse_string(sizeof(u8), &tmp, data_len - pos,
 							  &blk->name);
 		if (!tmp)
@@ -1339,18 +1338,20 @@ static int cs_dsp_coeff_parse_coeff(struct cs_dsp *dsp,
 			return -EOVERFLOW;
 
 		pos = tmp - region->data;
-		if (sizeof(raw->ctl_type) + sizeof(raw->flags) + sizeof(raw->len) >
-		    (data_len - pos))
-			return -EOVERFLOW;
-
-		blk->ctl_type = cs_dsp_coeff_parse_int(sizeof(raw->ctl_type), &tmp);
-		pos += sizeof(raw->ctl_type);
-		blk->flags = cs_dsp_coeff_parse_int(sizeof(raw->flags), &tmp);
-		pos += sizeof(raw->flags);
-		blk->len = cs_dsp_coeff_parse_int(sizeof(raw->len), &tmp);
 		break;
 	}
 
+	footer = (const struct wmfw_adsp_coeff_data_ftr *)&region->data[pos];
+	if (sizeof(*footer) > (data_len - pos))
+		return -EOVERFLOW;
+
+	static_assert(sizeof(blk->ctl_type) >= sizeof(footer->ctl_type));
+	static_assert(sizeof(blk->flags) >= sizeof(footer->flags));
+
+	blk->ctl_type = le16_to_cpu(footer->ctl_type);
+	blk->flags = le16_to_cpu(footer->flags);
+	blk->len = le32_to_cpu(footer->len);
+
 	cs_dsp_dbg(dsp, "\tCoefficient type: %#x\n", blk->mem_type);
 	cs_dsp_dbg(dsp, "\tCoefficient offset: %#x\n", blk->offset);
 	cs_dsp_dbg(dsp, "\tCoefficient name: %.*s\n", blk->name_len, blk->name);
diff --git a/drivers/firmware/cirrus/test/cs_dsp_mock_wmfw.c b/drivers/firmware/cirrus/test/cs_dsp_mock_wmfw.c
index 5e1d5a810afe..b4c6f7dcd40d 100644
--- a/drivers/firmware/cirrus/test/cs_dsp_mock_wmfw.c
+++ b/drivers/firmware/cirrus/test/cs_dsp_mock_wmfw.c
@@ -264,7 +264,9 @@ EXPORT_SYMBOL_NS_GPL(cs_dsp_mock_wmfw_start_alg_info_block, "FW_CS_DSP_KUNIT_TES
 void cs_dsp_mock_wmfw_add_coeff_desc(struct cs_dsp_mock_wmfw_builder *builder,
 				     const struct cs_dsp_mock_coeff_def *def)
 {
-	struct wmfw_adsp_coeff_data *v1;
+	struct wmfw_adsp_coeff_data_hdr *hdr;
+	struct wmfw_adsp_v1_coeff_data_strings *v1_str;
+	struct wmfw_adsp_coeff_data_ftr *ftr;
 	struct wmfw_short_string *shortstring;
 	struct wmfw_long_string *longstring;
 	size_t bytes_needed, shortname_len, fullname_len, description_len;
@@ -276,25 +278,29 @@ void cs_dsp_mock_wmfw_add_coeff_desc(struct cs_dsp_mock_wmfw_builder *builder,
 	case 0:
 		return;
 	case 1:
-		bytes_needed = offsetof(struct wmfw_adsp_coeff_data, data);
+		bytes_needed = sizeof(*hdr) + sizeof(*v1_str) + sizeof(*ftr);
 		KUNIT_ASSERT_TRUE(builder->test_priv->test,
 				  (builder->write_p + bytes_needed) <
 				  (builder->buf + CS_DSP_MOCK_WMFW_BUF_SIZE));
 
-		v1 = (struct wmfw_adsp_coeff_data *)builder->write_p;
-		memset(v1, 0, sizeof(*v1));
-		v1->hdr.offset = cpu_to_le16(def->offset_dsp_words);
-		v1->hdr.type = cpu_to_le16(def->mem_type);
-		v1->hdr.size = cpu_to_le32(bytes_needed - sizeof(v1->hdr));
-		v1->ctl_type = cpu_to_le16(def->type);
-		v1->flags = cpu_to_le16(def->flags);
-		v1->len = cpu_to_le32(def->length_bytes);
+		memset(builder->write_p, 0, bytes_needed);
 
+		hdr = (struct wmfw_adsp_coeff_data_hdr *)builder->write_p;
+		hdr->offset = cpu_to_le16(def->offset_dsp_words);
+		hdr->type = cpu_to_le16(def->mem_type);
+		hdr->size = cpu_to_le32(bytes_needed - sizeof(*hdr));
+
+		v1_str = (struct wmfw_adsp_v1_coeff_data_strings *)&hdr[1];
 		if (def->fullname)
-			strscpy(v1->name, def->fullname, sizeof(v1->name));
+			strscpy(v1_str->name, def->fullname, sizeof(v1_str->name));
 
 		if (def->description)
-			strscpy(v1->descr, def->description, sizeof(v1->descr));
+			strscpy(v1_str->descr, def->description, sizeof(v1_str->descr));
+
+		ftr = (struct wmfw_adsp_coeff_data_ftr *)&v1_str[1];
+		ftr->ctl_type = cpu_to_le16(def->type);
+		ftr->flags = cpu_to_le16(def->flags);
+		ftr->len = cpu_to_le32(def->length_bytes);
 		break;
 	default:
 		fullname_len = 0;
diff --git a/drivers/firmware/cirrus/test/cs_dsp_test_wmfw_error.c b/drivers/firmware/cirrus/test/cs_dsp_test_wmfw_error.c
index e7bf5dc474f5..2357d28d187c 100644
--- a/drivers/firmware/cirrus/test/cs_dsp_test_wmfw_error.c
+++ b/drivers/firmware/cirrus/test/cs_dsp_test_wmfw_error.c
@@ -780,7 +780,8 @@ static void wmfw_v1_coeff_name_unterminated(struct kunit *test)
 	struct wmfw_header *header;
 	struct wmfw_region *region;
 	struct wmfw_adsp_alg_data *alg_data;
-	struct wmfw_adsp_coeff_data *coeff;
+	struct wmfw_adsp_coeff_data_hdr *coeff_hdr;
+	struct wmfw_adsp_v1_coeff_data_strings *strings;
 	struct cs_dsp_coeff_ctl *ctl;
 
 	/* Create alg info block with a coefficient */
@@ -800,21 +801,22 @@ static void wmfw_v1_coeff_name_unterminated(struct kunit *test)
 	KUNIT_ASSERT_EQ(test, le32_to_cpu(alg_data->id), cs_dsp_wmfw_err_test_mock_algs[0].id);
 	KUNIT_ASSERT_EQ(test, le32_to_cpu(alg_data->ncoeff), 1);
 
-	coeff = (void *)alg_data->data;
+	coeff_hdr = (void *)alg_data->data;
+	strings = (void *)&coeff_hdr[1];
 
 	/* Write a string to the coeff name that overflows the array */
-	memset(coeff->descr, 0, sizeof(coeff->descr));
-	memset(coeff->name, 'A', sizeof(coeff->name));
-	memset(coeff->descr, 'A', sizeof(coeff->descr) - 1);
+	memset(strings->descr, 0, sizeof(strings->descr));
+	memset(strings->name, 'A', sizeof(strings->name));
+	memset(strings->descr, 'A', sizeof(strings->descr) - 1);
 
 	/*
-	 * Sanity-check that a strlen would overflow coeff->name.
+	 * Sanity-check that a strlen would overflow strings->name.
 	 * FORTIFY_STRING obstructs testing what strlen() would actually
 	 * return, so instead verify that a strnlen() returns
-	 * sizeof(coeff->name[]), therefore it doesn't have a NUL.
+	 * sizeof(strings->name[]), therefore it doesn't have a NUL.
 	 */
-	KUNIT_ASSERT_EQ(test, strnlen(coeff->name, sizeof(coeff->name)),
-			sizeof(coeff->name));
+	KUNIT_ASSERT_EQ(test, strnlen(strings->name, sizeof(strings->name)),
+			sizeof(strings->name));
 
 	/*
 	 * V1 controls do not have names, but cs_dsp parses the name
diff --git a/include/linux/firmware/cirrus/wmfw.h b/include/linux/firmware/cirrus/wmfw.h
index eae24dde9e41..01e6bb11573d 100644
--- a/include/linux/firmware/cirrus/wmfw.h
+++ b/include/linux/firmware/cirrus/wmfw.h
@@ -139,14 +139,18 @@ struct wmfw_adsp_alg_data {
 	u8 data[];
 } __packed;
 
-struct wmfw_adsp_coeff_data {
-	struct {
-		__le16 offset;
-		__le16 type;
-		__le32 size;
-	} hdr;
+struct wmfw_adsp_coeff_data_hdr {
+	__le16 offset;
+	__le16 type;
+	__le32 size;
+} __packed;
+
+struct wmfw_adsp_v1_coeff_data_strings {
 	u8 name[WMFW_MAX_COEFF_NAME];
 	u8 descr[WMFW_MAX_COEFF_DESCR_NAME];
+} __packed;
+
+struct wmfw_adsp_coeff_data_ftr {
 	__le16 ctl_type;
 	__le16 flags;
 	__le32 len;
-- 
2.47.3


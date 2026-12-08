Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729391;
	b=MsxpGPA9SBLejfN6QXHPaA7xlon3p3KQ4CDvLA77FQMmM5KZqNOr85YUXYr5QhlV/LZW
	 zh5lRoPFmTJK7aMVKKDfbQxrmY6K1wFgGIlSd3Dres9i6BjWsAOw4aH7VQq0T9Mk5QR2P
	 WgDtdzC9e1CCcn19Mtls6sk818qvHpPE1gL1tQNrMuLYGb+/zGULCym3ZTWtQy/Iyx64/
	 C7O/trMXxrGGeGpPjpb5PafvoRLyPjpmK34CawYffCyLZjy1OaYQxOlNTF5mqOWNdyCj0
	 qHddwnSkNNN/HFpQnDUznFgA7jaSh3vF78k6omfsjZHjXzd0NIM4D/5s1vGgpfRlWeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729391;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=bUpGQREZgIbg9kwUIlHCtoDWfy16XrtLFIZQBNMBsBI=;
	b=tEuDgzVbUgjHMwwuOkT7G2at+PZ5UrpbTNYDEjjoZIGkZAQWfc0dup1nwZtIiK17eqFJ
	 eIv5XNMAhp7q2lmzib2LKSXxhy/Pd15Ff7PSMhGNRFJB+KaJ28FCfmpZ/rs6KQGMG/acn
	 TNGxC5BYEhiBKfYML3I+WoNMW9ctpgtR9PjNoKllCulWrL7iq3bwOQZZfEBKyR2f00fQE
	 I/BEIOYUPMeTPLzAvPq5kL6HjDYgG0YUC9FWYlnnHAonRDkEbhapUFmrLjyc8OpF3ZFPW
	 tHMSE0pou1sQMob2CAx2cpDtZwMB9yhMloaIjqzseGm8fSUxojb0W0rXo2XdVa51OzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TyKnLPTT;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bsCiZJra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB07606A32D;
	Tue,  8 Dec 2026 11:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TyKnLPTT;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bsCiZJra
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BTMtU2381470;
	Tue, 8 Dec 2026 05:29:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=bUpGQREZgIbg9kwU
	IlHCtoDWfy16XrtLFIZQBNMBsBI=; b=TyKnLPTThHlCVQapLeGMKHDV7QFhmB3R
	wBycLB+TMCOkdIrekCndFXLuJkvuczXC4knDxqgtjh9yLKwXKmaoGS08xzVlztbl
	nYSP+Sw+1mZm1rymgO+Sg+m5UI1zNwh3+5wict7c0jR3jl3FbFghUIxdVarseqVM
	XnoVeTuYgn+hbqVSyHVVGMQBWb+SjX0UsA0WsJ6XrDK2SmTIKIXwWsxTfptj4CYd
	BTB7jKjhvaQTRxLNd+rIJgXRzw+ffo85qo1mcpMf/5GfC+vlaY+SeFQuYEuJqJYm
	EyxAu4I7NGgSZMrYJbCNjUu/NzKTXBXRRDI2vFZJzfLTNy8s6sT+oQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021074.outbound.protection.outlook.com [40.93.194.74])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb4012-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 05:29:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HUYAzWXpggwWq9CutDe1Nza7hwWlDUTWJvqlSeGsK6vR6Br/8lsIc8JDg9l8zeUfvTsBacojwQr5qJRi0+AgCPaDNIZYlIn4U+PnbHU3qbGtbPuOZZX2mr5C6s0l7Ae1vLMffgyI0tr6zth9GQw12f7MpOD2FtzzvL8jHkGXCXB0Yy+3qBv1oQWApgW83lxRYUdy8sHe7V8ZFRsVJcnAPkcGvbtgN2VmbCFKNd/BcY7m96VkHKqKp2jv56X5iNIoT2PIUqfpnxFc3hI9HefeC9WrCBxEcaNzBH5Dkj1FBGfizK016WLReDeefhPFSKCqWcRbD1Qjgq3t7JDt1bHO/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bUpGQREZgIbg9kwUIlHCtoDWfy16XrtLFIZQBNMBsBI=;
 b=tKbhjJVirRkw3VL3Hv6d3Wcc7HTaMZcvY0st1Hgw0QD1cEb7L8t1IATckpadVAIpSs+vA75PyvBkjeoBocKL0CSdRKW3hxe63HXrtO9E6yajxdnjWaenf9EKVpoH94I5MJx606XhspIAKd5sQa7AwfZJa9DpVP4pQBeraR3zV+ogNOz1GY7WoZoH8VK/U5ytbF413taRyCynJabQmXPpScuZrimfR2vatUwxUyzM2hCfzqOoWWHdJCdGjUI9YdfH3bS6WoiJnkSLKofL55+7H3rS/HOK9fX7Zx9nRi9RCjdwc626U093rvTPCmZ2TUIpzJG1AJVSh6oY3DLtiQp8RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUpGQREZgIbg9kwUIlHCtoDWfy16XrtLFIZQBNMBsBI=;
 b=bsCiZJra2DY0H5CI1y8mPlvBdn2OQVPSuAi9GXtDhDd/BrnvUn3J2hVVEvPV9iRqTdQ9cxhf6gTtHA3H9OSMzR87wXPVppHXdlpDRImRWp+MtCw4i1q62BBFablta3nNmYZAaYKXvq5G2aoPRRfTj4wIVeSLUWjrptMW0Rv5hCw=
Received: from SJ0P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::10)
 by PH6PR19MB616084.namprd19.prod.outlook.com (2603:10b6:510:3f7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:29:37 +0000
Received: from PH7PEPF0000000B.namprd04.prod.outlook.com
 (2603:10b6:a03:41b:cafe::53) by SJ0P220CA0002.outlook.office365.com
 (2603:10b6:a03:41b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 11:29:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH7PEPF0000000B.mail.protection.outlook.com (10.167.243.42) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 11:29:36 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 9FA43406543;
	Tue,  8 Dec 2026 11:29:35 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 85761820273;
	Tue,  8 Dec 2026 11:29:35 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH] firmware: cs_dsp: Split coeff block header and footer into separate structs
Date: Tue,  8 Dec 2026 11:29:35 +0000
Message-ID: <20261208112935.651665-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000B:EE_|PH6PR19MB616084:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 883ae0d5-a871-4d3b-83e3-08df551e8a97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|61400799027|11063799006|261009223027099003|261021121427099003|261021123027099003|16102099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KGP6Grj0ezL5rq0FcmxhE21CnxvATz0somAYa1sY0QY3slcE0vvH/CzBhn4OpJJSw6PjhSC2rV17zoUfnpw0yJUfu1iJfRGDThvBIkFIt6vpvAU1cHqF2InmYPowIn4TYHDyv+m512/Cc0T5KMQsLwHcyMsjidruBpgqX6GNPeteESqvgKdvDIjVUUkvO974IFGk+v7d2Dx9et/YG1+H1zCzTnSBQSwfIyuaHHOHO4nQ2wRUHaoLiILUB1FIsSYkEUNe5sgOd6n9qMhD0MhSD49C1MWByiLjWdiLk06vkHCmCB2fPEaW4/Ufn+gwH/7zYtYfyC2uUucVr5XHtNuciTBS9iz6TlXC9Kj+Jx8wa7R8JeDizXhF79upL2514WaTwNX/WpAQ70cVfJ4WizQ7pM8FODhz9TvUgdQI97s+Op6FQByCqEwLFyg+kPyRPG4UnVHVtzkzZZ83UspGiGQi+APTlFcnE1Thxn6hm4ShWNFUkxzmwyrqt1otACoTXrkVUgz1c1eZQtKJwmUdS/Lt7274cYKnhgUYorv1LSnQo+YXYX9hpkT/2vQ7oO5kIzxL/EhXJrY9sIrxsbq2y9w76bgTbbgVPRbHhyOKgtpPy2gnskO+I+18WIi7+Gls05md4Zg7DcHE8B1ep+lBT30tEW5CQKYaVsWMCBEBUj31ghzCAaH+Gq8L5mZLA+ROsiTV/0NcbCaltXJbGZPouFpSkw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(61400799027)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(16102099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261102130727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6qK4aTocQh2uERpwtQZDY+FrkZNmUpvBV0DbSD4Ej5GLD7PnDYW7J7goJ+k9Jf1dP/NRB/2Js745rPpQYGl7XRB9VxLSWFnyCUK2hPiFVMHC3V3ZZ94apZfjCrRBKb5IfVhZZMIPg6DDArOZNXr7unlq73va/QKEBsHnYpguwmJE6CH5qro8hr8qIDPvO5jDPbZwDLlC6cOLcXYIyD+lEhxnvk9VBFXVajbPKex07jvyRl3wI7yEl+gLjuipcTGE8zOeqkUI8DQumDSk4EPrU55Gi/q3232vg18vQ6SpnBiISDuZvWA1u7iFcqsHZU+L+sDONUJYRd+Ne4OwDG+BXeol8UoZISR66HFPlMvcR9M7MGiE+E2qrkj57miCKuw8vy3wqorB3252mn6p2l4AVvfiKPp6CTMHoNAlB6AzbtTc2lnCkhxmg+44rJrdq9M0
X-Exchange-RoutingPolicyChecked:
	As0vi+AO1Ry2hot1Tn6814BGd3YWjUX1xfQR1PcXOz8mDRpZ2yJa8qN2uE+9OmTLZG4nFQeYeXeTfzMcfC3BnTAURJ+An82n8aUMc4ITrx6CX6agrr29ROC+/oMpRYQja8AwQVrzr2OQjQw82u492fRxi6ZI+Jd7TtVCuPhZbgAhXW3z0TLQvx+sv/Ts0c6qChcZj88dmO7Mlwjl2M6EfPMcjFWO3ZBUmgR7PCUBBiw71srGCWkpoostZl+cKjfIyqvAmCmgijCVrpQ9QkQvz9pSe95GiKlaV5tZyx8DWtFXV0kz9+Wr8jcDz9eJXrtNiCeAjgg7sXZs72xHFdI1Wg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:29:36.9342
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 883ae0d5-a871-4d3b-83e3-08df551e8a97
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH7PEPF0000000B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR19MB616084
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX4fMtzwZLysrc
 5olPORGZF2v4t8XY3m2jB3seNqxn8sFz60KBPv7gmyKzK5z/YJ3CuYw5Hg8pxRomvv1Y95IE+ui
 IFDeFpnn2ZFjplLP7lnA1mjvWKIXwCA=
X-Proofpoint-GUID: UyKfagL1LUZMvxa4zrx_S_JdUB8UN8nU
X-Proofpoint-ORIG-GUID: UyKfagL1LUZMvxa4zrx_S_JdUB8UN8nU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX8zuhyt5dAhCR
 5eWyYRoBqiKjdPvO0mq4QG7DkH2qGwmm/0iRLG4P+/XHNnZBzRn8gtbOwR/S7nt57gajaewn3y4
 xMw+DWDOxy3q8r6f4/boPOHYh5zN3s9DGXtyOiUclTsbMes87D0qgiLHf3fs/90VB/o/EZDBoWr
 agDq/oQh2ZVpLnidvzcXLSmYjFHdEJSJ/seTxZlCGbLOvyOjI/gzYVqVxxgpmcsDGqN8M/IC+sx
 buX4U8HeM+BfuD36NlGfBJNE5BBsrGK+gR4XqPvZSI1H1MTJ6+P94NEBlEUYLJMv4w6no4nyOAC
 rMn+dl4aqRNHkJs6Gz/gQiiB8YpVbzbpAHANvVqrTasIgGfXVcAmpHjY/cxrE9KUc+RT/8pwkiA
 40uQ85g4QWT9dPBqXxTFMgfkZtUjQeTCUnY4BrINXxk4CIGJp58E7XGui48QqiNLe5YXCsKIAUh
 cJKh/rW3RdcJedpajiQ==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b17ea26 cx=c_pps
 a=pHX0GuESvmlUVbyXmFftrw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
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


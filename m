Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307286;
	b=wUax5u7hDKT7O7ZJz9HHkF8jeISno4wCOEkLPIjrrvHuGdfqUzp6nHu4LYeFFJdhTC2s
	 sZ0/bagnHa7D5/oIM6vbwhI/ke3af5VZ8Qb5kP/mf/m5nc0gXXK2lP6EAYQ8iVkaEx14u
	 /p4ijT/jX8I2c2875JPOwYO8dgXmp5OmZQhk2wX2h4Z6wvHU2XpRM6P7vyhEIQBM3vszs
	 ZvM416jPMkHzVxQ6vaDxh/unEI1JvTLXZxWTZdD214EnGRO9O2SwnsE5VdPegwGUGYhvl
	 3u+FPsN9uVNRaFff03XWK54CG85YU7RXzstG0TqiKqyp7yttxJaSl5kWR4KmxlIp3Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=uH+ct/7Yj1R3LBtMWzwegokKLmUq6H3+pfl8xo/t1Vg=;
	b=eXoQkOrOZfaH5KNc66YB+NzIZQZBMOZvbjcWmJxSSJoquWJhozRXwvltmNQ4oI1DA0a0
	 DMj1jsTXQK9noRMEQw0sbo1NSuY63ZQ6tLXpZUUomxl3macJ4DYIPgiKl+NrkQxg4KqAi
	 L6DoPj4jO4BGfi/jPw7pMLmD2UO12fE5fmM4lSszANWUnDL8WDoC3lHuXJU3ha9PEOJHc
	 WQboT9pKNaWaakH3ezpNQNF3XT8VwWByGE/Z5aQ7JZ/RaJdm9CIvS7c7yAFZkG3KqtW4k
	 vNra2X/iF2q8iwD2QTebSZx4ojW+GIwdX1o/ZHwF35zMjBfab2x2pBBNFuNmhpdjSZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HEfaOrlM;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=TeyOyOue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B84606A69B;
	Thu,  3 Dec 2026 14:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B84606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HEfaOrlM;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=TeyOyOue
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrAmm3580815;
	Thu, 3 Dec 2026 08:14:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=uH+ct/7Yj1R3LBtMWzwegokKLmUq6H3+pfl8xo/t1Vg=; b=
	HEfaOrlMaL8w73dVpWwUhHsygdHsHQ1JwgtfvWjAOnJDwdYpyMc/OduApslr/GB5
	oAlHA0yURt+0tPjE+ftj4nm7gtuIP3QYXR0KzoyY7X540r65lJxbk+Wv7fPozgWb
	9ryWeUzlUn5WVSN1jU1ksk0SDc6Vm5rMe3DoJORdNwyvx9uzdUNLu6vH0kQgGTsx
	RRQaW7Fit8iiozuiRoLk9GihSagpLAtpKeXD8UKWGiSrzMfHclUjcSsYd4RfX61g
	Xuz7VDzHJiNcrur85zdE3xN4cRmVP5CK59n3S6uq6c6EHeNqor0jhpIEB1JRPKKr
	p1ZbVli7osKq1I4WPmfWRA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022140.outbound.protection.outlook.com [52.101.48.140])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjgsw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMWPDd120i0/5mIrvdZtEXFXmUW2yNYafzykcSNgFROLXmsgQWT9D3Xz7zPSMssq55CB/tMt3s3wj18m570gW5Kd5FmkrCaARRmo+r4sBGi0BvIDfU3sfJ9NdhK2Vo/McZQgtBypzjxBV+SphDdrhLLfxegdu83CqwnT5hylygw5sU18IVAsSvaw07kEPZV8eRP8HnViQVPKol0rZNyEFKKVLzGWuBwYLugtWe2f142FnNYGMubMieAOr1BNo7XbA2mgR6I6Jb9yok9GizLkibxX4e0d5i05b47w46r25BBZniglbVOZmYl09NfyhD5+iM2TBQF53VP5bLaaU1YYuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uH+ct/7Yj1R3LBtMWzwegokKLmUq6H3+pfl8xo/t1Vg=;
 b=qw0zdwHYqc0cV7h3jUI7ToCOMMndWC0Ta2jbOz+jeUty+vI0unlJ4SjwfVs8KZKQOmm5xz0BcbIqg7Os2cjvW6nCJXLSHFXoYzHFStIl+2MKk6Xfxi9ausTXli0mT4060BSQioawKaRtJW97YWG+YVM+D3MCqF5bBd4AOz6AS/hUs0aESiDOw7L7J6q5WvAi+Rg6eUcBO6cAqgCYGOcqev9HCr8OtQNoB8eoOpvR2qduCC3UDvUFh3kKD9yUtRgT/hIAhpU7gwl5/4R5iIt2rgvMxwlCR/qquj6tXWnjAD8mL2QC54PsLSgFCEI5OEA9Pvlb0rdF+DoLD37fN/gypg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uH+ct/7Yj1R3LBtMWzwegokKLmUq6H3+pfl8xo/t1Vg=;
 b=TeyOyOuerfGt/J50FH4m/Eh130duyGKjSnO4URdQYEdnxk+qQtiaAl64YssN4d1zswM2xjQPs8/rUpFfDC8bo72ZvtA8YJAe5raxzIz1SepiXJTgeDO4vl8hXVXMhnrvqqgCMeCa16SKCjqfA3V/xGi57m/b4vzrxNhVwAFj7nY=
Received: from MW4PR04CA0380.namprd04.prod.outlook.com (2603:10b6:303:81::25)
 by EA3PR19MB9619.namprd19.prod.outlook.com (2603:10b6:303:2b0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:14:19 +0000
Received: from MWH0EPF000DD30D.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::50) by MW4PR04CA0380.outlook.office365.com
 (2603:10b6:303:81::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:14:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000DD30D.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id C6ACC406555;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 96F65822560;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 6/8] ALSA: hda/cs35l41: Store filenames of successfully loaded firmware and tunings
Date: Thu,  3 Dec 2026 14:13:08 +0000
Message-ID: <20261203141359.150688-7-sbinding@opensource.cirrus.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
References: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30D:EE_|EA3PR19MB9619:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 72fcec49-06ab-4d56-b569-08df5147b81c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|22082099003|18002099003|16102099003|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	W+h8pyqNS3d9ZbTumx/xbo85wZSfLuPnF2fXMvv3mMzgWWiuLHe1QrVj16IgIGVChcj8CylJhbka8bbgpRFQl0a7/+sNz8460Oh1uonNbvRjWPGN+ufi0bHH4hFue7mK9hwn0cyqsqJ+TSppbJeYTDyGE9m0/LEZnwFAAhTYRq83BtDg0I4YVc834qMFaOASwqml+09yeVId8DT+xR3B73jno8cQ8RtNmG3FzlAQ1Dim++Hnd+euux8ngCFRpgsTipnslQN1uecer5mvcD3o0xQ2tx0BTNWWYsctYeoDRrf/bPuJOPmw+ThD3KdQmfg2Ce9tKpiZfQgHBoLpttndSAzJAWxgmfdH8M+7uVj5DMWtXhW18msbXv1eVI8wRDWoDu9d8CrLAHM0BEVQ8bCSGQ0XHx3sQZ/HIyOBaUZBF+y8sN5+LB4k3zRv2hNi1T/vxeSmaUYGD9M95ZxaJrCIFGMsKsaLkTr3snU6bs3SNC2VjZR9RrktJ+V2a1MUi2Feu9cXG1eO7q2sEGkTJzA7KApQrh4D5431N9tDB/EKSMUhd0EqI3YilUWREV4Vo8pF4JdZq4LxJGjTCI6pjcOUOre70wlq330eg98FMZ7Xlz4grl8YwCy91wSN1dv8+O3ZU4qML5n2mesva2YHthO4O1dT5vOMahrIP+ZHimsL7Rs8yNJ/Cs5Y77cBBWg5ee7hokVPedWSWXII+NydCxefCw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(16102099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gi8Tm+c8GbDNGHwVQ/cTzPBihJy/bA3fNR9nQsBUNhniPFhNyaKkzxkSVu1KpDHVTGOByy3UQ339mwu+PybzO2jCkHpJy2d1X9V58jHnnoxdPhAPoqJBCnbJKuTI5QMEOoJUkMCjPgd/dqki9YWVN75s3knCXTR8CDNazCehNtLDpaUUprXK1QlhwPPcnrXNtpEuQAugVk5tLztqYOQTrPP/DnuDJZtgDjGyvx/auKMxKM7Se75ZtM0CLJ2iiGdTg+xFPNMilVXFbtAxOlKY7KIJhWB5q7t37NjRT/trPOkuRdPE+LhiEGjRWI1iAkxG/0m1IpEjirGrdouiemU5hoq8835Xam/2cImVNJs3AS95LuqNIxPWQ9VnOIvyMW8GFDBcd81LTzu1O52wd4Q+owa8QPoQUsbMqm7ZbIbJKNW8ce2j1fYyEgVIn7YMVj4j
X-Exchange-RoutingPolicyChecked:
	axyxAVyXVNjil7Vr8n7693zyxwB79cDXZKRDM+6liEp9gbddFm3pkTJK8Ag2qQ3EmRbSpUEkCWFHMFOGTXAUYNIiu+8ZnB1TpaEou85DSSGZ57wgTxVGGLjcwxlICqlhd7IA9sor7aQo5tisWdiZGSXgZuYzwfRID5gUuC+bVstT2IeVRUy2BWlqt2pbTcmz3Hq1BzN7ZDSN3nObXqX3gQVhXjVKYGLKBDCnyVfXF0w7556CDHynK51GP5clzMb//KXt78iPk+0SwmHNlxHByLq6GiFvSfK2zlYAJT1/wEhVjNHsJNUk82KyyPxzwMQhBTv759Mq14KemnzGANPYgw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:18.0064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72fcec49-06ab-4d56-b569-08df5147b81c
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000DD30D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB9619
X-Proofpoint-GUID: sYERhEsIYQYtY8DgiTqDdi0_Hr-A9cvw
X-Proofpoint-ORIG-GUID: sYERhEsIYQYtY8DgiTqDdi0_Hr-A9cvw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX0rtz+xciPNAC
 EC9tK5cXnZVpiK7pWBKvC6n1guzsuQlmQBOi5rnoUMx6DhSDyB5JPu7ffWMiMFoapGQSkQK9weV
 h4nechxKo+Fy0swQlU7zVSRMUr4xNFE=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b117941 cx=c_pps
 a=j1s/UBwfdopMoDbT8vzgZA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22 a=w1d2syhTAAAA:8
 a=A7nQKJpAKfRNLE_fIZoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX4BC8mE1KtTW2
 +vaM16VeGx75rH/IbcwJfQA0/eLOLuzr2FcnkTiVtMZJuYoUDGGojWOiV9kLtG6f8En0lP5Z85e
 GXSRy3jwWGE+jdZNnCtdg8ZFlQpj01HbqYMItypAorbekQZlL1v4Jq/3sUwxpOjM4xEg6RD4upd
 8Ar1kqRI+4o4Q9BngJ+7/NvIEpdaLOAviJIsP+qJSYTDxi+/6JZ+MsTI0ZFtyFh2+lRYVWBoRJM
 MFoCrHlaKZvgvyzTGuhkSWl06nz7YQl2589nqh3DzNF9T9B1XkAY4ie3jQ2m0uYAZ7LxJHezX91
 yEaYgC301UfxEmJzjRiTbMMczqflNARzgVijyP7iFUbbnP/K8Br9tm3NVj5FXGaBXghWEtirTBn
 sQZ2C9CcMNtkRDGAILoipbLMvdd8zBpGqHsWQQ+Q6vRvqwm+IL4BWtXUgGeo1+DpAPud1M863wg
 heJVNwF43huyeekh3dQ==
X-Proofpoint-Spam-Reason: safe

When the CS35L41 HDA driver loads firmware, it typically loops through
possible filenames, requesting each and stopping when it finds a valid
file.

Since firmware is sometimes reloaded - such as during system resume,
it loops through the possible filenames each time. However, since the
filename will never change, we can store the filename when we
successfully load the firmware for the first time, and reuse it later.

This ensures that the only firmware files requested by the driver in
system resume are the same as the ones cached during suspend, since
only successfully requested firmware files are cached. This prevents
unnecessary file access during resume - if a cached firmware is
requested, the cached file is used, eliminating any potential blocking
calls to the filesystem.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 47 +++++++++++++++++-----
 sound/hda/codecs/side-codecs/cs35l41_hda.h |  3 ++
 2 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index 2c6efd07df80..51ac11270c88 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -142,6 +142,7 @@ static int cs35l41_request_tuning_param_file(struct cs35l41_hda *cs35l41, char *
 		dev_dbg(cs35l41->dev, "Failed to request '%s'\n", *filename);
 		kfree(*filename);
 		*filename = NULL;
+		cs35l41->skip_tuning_params = true;
 	}
 
 	return ret;
@@ -308,6 +309,7 @@ static int cs35l41_fallback_firmware_file(struct cs35l41_hda *cs35l41,
 	if (ret) {
 		release_firmware(*wmfw_firmware);
 		kfree(*wmfw_filename);
+		*wmfw_filename = NULL;
 		goto err;
 	}
 	return 0;
@@ -325,6 +327,25 @@ static int cs35l41_request_firmware_files(struct cs35l41_hda *cs35l41,
 {
 	int ret;
 
+	if (*wmfw_filename) {
+		ret = firmware_request_nowarn(wmfw_firmware, *wmfw_filename, cs35l41->dev);
+		if (ret != 0) {
+			dev_err(cs35l41->dev, "Failed to request known file '%s'\n",
+				*wmfw_filename);
+			return ret;
+		}
+		if (*coeff_filename) {
+			ret = firmware_request_nowarn(coeff_firmware, *coeff_filename,
+						      cs35l41->dev);
+			if (ret != 0) {
+				dev_err(cs35l41->dev, "Failed to request known file '%s'\n",
+					*coeff_filename);
+				return ret;
+			}
+		}
+		return 0;
+	}
+
 	if (cs35l41->speaker_id > -1) {
 		ret = cs35l41_request_firmware_files_spkid(cs35l41, wmfw_firmware, wmfw_filename,
 							   coeff_firmware, coeff_filename);
@@ -374,6 +395,7 @@ static int cs35l41_request_firmware_files(struct cs35l41_hda *cs35l41,
 coeff_err:
 	release_firmware(*wmfw_firmware);
 	kfree(*wmfw_filename);
+	*wmfw_filename = NULL;
 fallback:
 	return cs35l41_fallback_firmware_file(cs35l41, wmfw_firmware, wmfw_filename,
 					      coeff_firmware, coeff_filename);
@@ -514,6 +536,9 @@ static int cs35l41_load_tuning_params(struct cs35l41_hda *cs35l41, char *tuning_
 	char *tuning_param_filename __free(kfree) = NULL;
 	int ret;
 
+	if (cs35l41->skip_tuning_params)
+		return 0;
+
 	ret = cs35l41_request_tuning_param_file(cs35l41, tuning_filename, &tuning_param_file,
 						&tuning_param_filename, cs35l41->acpi_subsystem_id);
 	if (ret) {
@@ -538,8 +563,6 @@ static int cs35l41_init_dsp(struct cs35l41_hda *cs35l41)
 	const struct firmware *coeff_firmware __free(firmware) = NULL;
 	const struct firmware *wmfw_firmware __free(firmware) = NULL;
 	struct cs_dsp *dsp = &cs35l41->cs_dsp;
-	char *coeff_filename __free(kfree) = NULL;
-	char *wmfw_filename __free(kfree) = NULL;
 	int ret;
 
 	if (!cs35l41->halo_initialized) {
@@ -554,23 +577,23 @@ static int cs35l41_init_dsp(struct cs35l41_hda *cs35l41)
 
 	cs35l41_set_default_tuning_params(cs35l41);
 
-	ret = cs35l41_request_firmware_files(cs35l41, &wmfw_firmware, &wmfw_filename,
-					     &coeff_firmware, &coeff_filename);
+	ret = cs35l41_request_firmware_files(cs35l41, &wmfw_firmware, &cs35l41->wmfw_filename,
+					     &coeff_firmware, &cs35l41->coeff_filename);
 	if (ret < 0)
 		return ret;
 
-	dev_dbg(cs35l41->dev, "Loading WMFW Firmware: %s\n", wmfw_filename);
-	if (coeff_filename) {
-		dev_dbg(cs35l41->dev, "Loading Coefficient File: %s\n", coeff_filename);
-		ret = cs35l41_load_tuning_params(cs35l41, coeff_filename);
+	dev_dbg(cs35l41->dev, "Loading WMFW Firmware: %s\n", cs35l41->wmfw_filename);
+	if (cs35l41->coeff_filename) {
+		dev_dbg(cs35l41->dev, "Loading Coefficient File: %s\n", cs35l41->coeff_filename);
+		ret = cs35l41_load_tuning_params(cs35l41, cs35l41->coeff_filename);
 		if (ret)
 			dev_warn(cs35l41->dev, "Unable to load Tuning Parameters: %d\n", ret);
 	} else {
 		dev_warn(cs35l41->dev, "No Coefficient File available.\n");
 	}
 
-	ret = cs_dsp_power_up(dsp, wmfw_firmware, wmfw_filename, coeff_firmware, coeff_filename,
-			      CS35L41_HDA_FW_ID);
+	ret = cs_dsp_power_up(dsp, wmfw_firmware, cs35l41->wmfw_filename, coeff_firmware,
+			      cs35l41->coeff_filename, CS35L41_HDA_FW_ID);
 	if (ret) {
 		cs35l41_set_default_tuning_params(cs35l41);
 		return ret;
@@ -600,6 +623,10 @@ static void cs35l41_remove_dsp(struct cs35l41_hda *cs35l41)
 	cs35l41_shutdown_dsp(cs35l41);
 	cs_dsp_remove(dsp);
 	cs35l41->halo_initialized = false;
+	kfree(cs35l41->wmfw_filename);
+	kfree(cs35l41->coeff_filename);
+	cs35l41->wmfw_filename = NULL;
+	cs35l41->coeff_filename = NULL;
 }
 
 /* Protection release cycle to get the speaker out of Safe-Mode */
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.h b/sound/hda/codecs/side-codecs/cs35l41_hda.h
index 6fea4b2ad0ac..64ee70c31a43 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.h
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.h
@@ -93,7 +93,10 @@ struct cs35l41_hda {
 	unsigned int tuning_gain;
 	struct cirrus_amp_cal_data cal_data;
 	bool cal_data_valid;
+	bool skip_tuning_params;
 
+	char *coeff_filename;
+	char *wmfw_filename;
 };
 
 enum halo_state {
-- 
2.43.0


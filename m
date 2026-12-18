Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587801;
	b=ZbcK8SWwHOgkojegC6ku7sYuAeKIqWfhW9hxYhq4sHhBAYVQbK8zpXHYYKm7tevFSgmi
	 jtfzh3GAuOe/EPcu0kYb4UVrUuA4w+RWuqeQP4lshOnIuHBVCthPy7HhcnPWQgSTkyPE0
	 bjl+uKaZIK0dcVkTa5vleizCZR3cPYX+QhIo0OhZ178EZ4x8nPJmJpXjpe0EdQIIKkNQ6
	 NIfIKOTrRziKi4dzVM/N+nAUoNt85T6tAmaROKrDg8uLC9c471k546Ip4r1URbruO3gEi
	 /LvmoXNGqo//lpqhiiwqUmpPebb6aAK7fwJsJvB5ZFDXMXWGV2fyN3haMU4qFMW8xIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=BVXh0MjPZOTlzeB+470+ZvSlL9D+MZZ45U/SxSVTQu0=;
	b=sygENSLf2X02CCW7sWs64rpe7k4SONB4FR7akzPCnkAHJnNOZdrFlZYBfQ1Scq0orgv5
	 QLBT97HTy/4E5vE1xU/xouBTQZwQ/2bI8s/OZAE02RwAwjWdzHBKxirMA2/3/mcJYKIjq
	 EpEiV3iIuevIQUEvBmJxE4y3FtanxLX5upJ+dVcEkDgCLf9A/GSUSwCzwn4hPMUYSsl6M
	 haqZWNBa3oACzfW/Gm3D8z8Y4bOG9iu5KCO9tf+ycqHl1kWUyaKY797u5HAKLTo61zAt+
	 R+OCsJXtL/3iw8x7306K+bKG4Jj0i8XjxnihxpRU6KHthoOQqL3PF4jBz5ev5zEdBmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CB4EeVfV;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=RARDBb5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE8606A680
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DE8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CB4EeVfV;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=RARDBb5t
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7lZjM328254;
	Fri, 18 Dec 2026 03:56:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=BVXh0MjPZOTlzeB+47
	0+ZvSlL9D+MZZ45U/SxSVTQu0=; b=CB4EeVfVnJkyAP/dWfKQ9+LFCcz5bLwcau
	6F80FW88toP+u0AZfeIK6IOCUuswm2uS2EHxcGLuUS6ZUQ+el83mIzne7bGug/mm
	ASaVvsJHSnfhUn36IKnLfNfbqOL9EN/07GCuoHY+rX5CKCUxuM2CCkSmPxwBmyUf
	DsQdtuOP0OwVHbIjCA9NoEVnM4Od03yX5Z03jcycixhGUX94/IMB0nDU/UUwZTL4
	93bQ0J0HcurscJZ1qaGgOjn7kkQBwtET0GJg82I+j4cD5JOhydvI3okttdmZj0Ur
	Dq9ttb5LXkn2zhBEajRI/lQLN2vhZnUylhUe9bbKsKUop4QDuyvg==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022115.outbound.protection.outlook.com [40.107.209.115])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jkrh8uxc0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 03:56:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dmY5QLvSJAxjRsbvPoG6uJYiZyamI/kQhwDOJqEAYbUPbiIDR5FipOZaIuB/mo8p6AGteqpY//ZS1IcI0N+HpnoZJtd15A580kBh5CWUAd48K4heT0uEho5HEt4Ij2J/WEou/Vm+4kMnrptz7doPUbsVhmdGgUHsk5dUqY/z1MZFXYK4deXR9IDgmggnsRUwq1+NllTbo3hWNpACzsPRbjZnA++yXH1L56KUp++F9QLj/Ca7ynsG8ackOCuD+tfxg2nY1GmZXX8sKCAfQmEq4ilLOJoizQbuNr/DMF6tGtBqjO6Ber4F7EH+T0RFPdbQvRvYvSob3d3YEquJBvCJ4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BVXh0MjPZOTlzeB+470+ZvSlL9D+MZZ45U/SxSVTQu0=;
 b=sLCDSEYbFm8ZwBKR6g7a0S64xpq+w8hUXLyP7MQsu5JK7rsfy2VUEwvwHQ2Vd7vzhRaWaoC9RQFh+XgI4SCIr1gheKuZ5Vxu8AMZheC9+cuqLnUGbh7hKf/yxn6V80abG3Ng0CLw5A7MYqYhD9M1zbsZfl3NbuLU3hQ7lHQTWcqPPO94b4SUGx7nqWwdMRp47Knfi7v1EytNVga+qjB66RBIZDZpqfT+U95Kg6nSXSJ4F464fnePKuh3tSY46uMBrgrZ1OxT9yJT/vuwZn8UqEXobuD+zil+exsX1eItwXvKjoyDy61tYBrKXOJpqvm8d3UHdS4DNZpmdzEwet3PUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BVXh0MjPZOTlzeB+470+ZvSlL9D+MZZ45U/SxSVTQu0=;
 b=RARDBb5tbLicq6roxC+AEQPoI5IW0gLrJ21oqQ/u52IlVXhZjpexgCEWy8vUAe5Ahh7QEbYZ1kb7pWVxpNBm8jGMe4Kq0j63LdcuhpJhwS+uBE6QZhFwCRS7YlZXZj/14j3+cJOG8jG7Fb0mOKS/Nc74hJJnzyjox/9n1DLn/ag=
Received: from CH3P220CA0027.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::25)
 by DM6PR19MB3996.namprd19.prod.outlook.com (2603:10b6:5:240::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:56:15 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:1e8:cafe::85) by CH3P220CA0027.outlook.office365.com
 (2603:10b6:610:1e8::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 09:56:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 09:56:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id BE150406543;
	Fri, 18 Dec 2026 09:56:13 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id ABDAC82026C;
	Fri, 18 Dec 2026 09:56:13 +0000 (UTC)
Date: Fri, 18 Dec 2026 09:56:12 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: devopenm@proton.me
Cc: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH] ASoC: cs35l35: Replace static rate constraint with
 SNDRV_PCM_RATE_* mask
Message-ID: <ayUDPABonXfBwmB1@opensource.cirrus.com>
References: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|DM6PR19MB3996:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cacc761-633f-4a3e-1cf5-08df5ced277b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|82310400026|23010399003|376014|56012099006|11063799006|6133799003|18002099003|22082099003|16102099003|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ER3w0MGfioYmxdAu24EVpWpC2B3CYI4hnRYdi4EbY8i3a6Rrf3YJhN3LeAbQvWLfLP6ERnBo7AiegK0QQgtTM8PpnR/gSDnjRYHEfZQGnqiM4QIoSPNkuCAz1JvVlZpYFBz3tbhvtLYgGcWreQKacTPbw6rclWmqfwoUx6nJe6HJe8yWaoS9iLxul8a2l8mx/nXlVaLtaR4OzVAL1AOS8teHeTJBlG0IbAJkg0jepKHsKv0fjz4Ywx61iPEFNvSvQdWmyn+Kmjno+oH7gLku04rvVI/3Jf2k5+G0deFa7qsllLdkWDHVUXrtJIkxDclnFyjXva2H9Ftb6p8BX/6pPMxgmmFKV9OJEcBHZKQVuCFm6rStNze7dJh74Q7wEnRmvjdsCQ/8d5ATBIj+bU6GAWJ1dmA1KwNeVpSbV/O3XhCPOz3nH+bNAJylMH1I5boeFsXONzrB3o/2h6kAZiwW/nNJUVE/GjwC/6rPwM4A4vMBU5w6aRBTcK0Gkd4ERwrFbQzWqqgfehKe7549Tst5w3VNeP5BF6XVfjcRvaqqlA7DzBoKK+WVrUWDEEgXNO7zuh0fHOyTZEUdMgxP+P19LYob5gcvS6RBPsr619TaqTh75ch+u7tIM7CWMIDysPbUVXckMTr0lCuFZmwQOw2Swb5NiIbOPacCU7/rcY/lCkGaRXfDkJoLfbYgyEoMjzrI1eXQ4kAzySDyCHYQI55SYQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(82310400026)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(16102099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uPCUcuRQVd7pxEY3HVkfVzSsDNxZJ1F6F6+8on1aHNYpZBsWzje3VbU6vqNHXwyzu4yN2Rx9bkQhSOBV8s5iSDU8uXK1P5W/BcW4RC2H9/mWmwr/VrIWbQJesJ43rVz1rqUmyY0ENxgH2V/Icuas2AmfN2qSFUjEhrQE8UA2oOgcd1ddo99/oW66rs5YnhBtHt/LxLNU3GPk3IHLz5n/W9yIlwAj853X0jDe+6ljfWOlA8pLns4wY4ZeqWz0wRLHAuB3otaA1WGRu1FtuDpNLrt+/OjhoXqGJ3fj6E7bpxuu1vM5Od2cQHcBUjFr14qZv2vmj7lEBgcxus5Rwuez0Kxt8c55JhiXKhPQVftP8XQ9FbMZFbxt8lWaYbKJ5KNGPd/AzFDHIN7LGcsB7O+wbgs7xW2Jri9VmXF1AFUQi6E10WlCV+5oAvC+CKHkyeQd
X-Exchange-RoutingPolicyChecked:
	Kqehy2qToVJNZs0Wt1sPwcrlgetKV/ITcVViY6ZGQNQ2LIhannHJM+VSINQK96Yj/oR2TBNT5r1NXjYLcsdGQACqUqD0p8oEhFxh6yXklhwS7xMLHU7VhzPkbuZvuP9k6DF0swJCKpZteLv1mdnCuWGInDcSppoLEt7MU6m7vf/TN3+qz0vSYG3Gw2smvdcwEoGbRt5Y2mv1PthytC0Z59VJFZHHnfoRnIKgUk4P12VbTiaaSpuXtaExWMmn+Ucbn7FlEcrBWbRLo4lasiqg8K8rn/YVHLmO0kKFzlmJAStFrrzv2WWsVAff4Bmje2h3ipEN7K7609APJGyJuTF/NA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:56:14.7004
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cacc761-633f-4a3e-1cf5-08df5ced277b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR19MB3996
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2Y55987PgNc0
 wlVyshHTwQmKTOSWLWZiuEooUJ/+W7yxALb3fa2sPLyesDvdHl2kJrvMbKZjIPzmxMa2teuK4d3
 CDwKFqBfSnkpIeAwOxdkfMw1Ea1r2kA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4cSsBkKvGaEB
 xGH4Qm5eZbMhRgFu3St9wd/z87VQOl9AKoMFhorPE37nnrkvtnLWQktX5xJcf1wnUhlBqgyOZci
 UlERLufB456u48Bmgif/t9OwpaYK5pyj2fJOIQ9VuAXQhLobSBWUEl6DvVcdPdAfCvC0kifgPaH
 7qp9i/wSnsLChlhlAUglebEFYFdmFzGyt/bxvZDgWgoP0257hY1v/HymauRY45v1RGQWybbIY/g
 2D58+Htjs9F8wtSUJswFBRM67N6VU4T/8fyenznao64kQE+neYuTpd+mgh5i2Qr3TKwW3qWu1SM
 r8P4blh4emTOIcgIjJGjQoi7iwLVDhTc0M/zMMmS/OTx/3m0BhEZ00qEnUhmzq1ZC8gVkSopICa
 M/RaaC3wAf1hN0+e8QmVljGtKwMgjM6TgPd47dup3/5kDscKZE/IHwRZgoVDoba2qdm4wnejGRL
 228w9sKsE1QNu6Fvz7Q==
X-Proofpoint-GUID: v8jBT4GwWWULCUEqcWVVvdZrT7eQn6DK
X-Proofpoint-ORIG-GUID: v8jBT4GwWWULCUEqcWVVvdZrT7eQn6DK
X-Authority-Analysis: v=2.4 cv=MOT1C8Zl c=1 sm=1 tr=0 ts=6b250343 cx=c_pps
 a=ckbzw8NX8UamirBUBM1bcg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=U3IpDg98juwPOpCdTekA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Fri, Dec 18, 2026 at 08:02:01AM +0100, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> The cs35l35 driver declares SNDRV_PCM_RATE_KNOT on its DAI streams and
> registers static snd_pcm_hw_constraint_list rate tables in
> cs35l35_pcm_startup() and cs35l35_pdm_startup(). Neither rate list is
> ever modified at runtime.
> 
> In DPCM setups where the backend runs at a fixed rate via
> be_hw_params_fixup (such as 48 kHz) while a frontend (such as an 8 kHz
> voice call DAI) has dpcm_merged_rate == 0, calling
> snd_pcm_hw_constraint_list() in the backend's startup() callback
> mutates the shared fe_substream->runtime and rejects the frontend's
> 8 kHz rate.
> 
> Replace SNDRV_PCM_RATE_KNOT and the startup() hw_constraint_list calls
> with static CS35L35_RATES and CS35L35_PDM_RATES SNDRV_PCM_RATE_*
> bitmasks on cs35l35_dai[]. Non-DPCM links and DPCM links with
> dpcm_merged_rate == 1 still enforce the exact same rate masks via
> snd_soc_runtime_calc_hw() / dpcm_runtime_setup_be_rate().
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles

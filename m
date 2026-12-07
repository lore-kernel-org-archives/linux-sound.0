Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663662;
	b=uqLuILdphktKi3bAxYLy68NjiROiqPF+pSjYTg+ERqrYK2Jq5zR5E2hi9aQiQCJa7eLT
	 0wixDVyR3I23nPlLsaSD5h3uqeYNu89NJxcF9PAmIwGeyir4j8CJ88IyOCUmD1zbUq2JX
	 /3BlSV3CaBaGO63Xy8FlYGkabsIjIDwqqQsRRF0QVhW9xmdO6/k9QLvzshxnXAKvHU8Io
	 cFzDwUQwXdAhuRZlIy/y/s3EqUHi5W6zjmGzBGAiVEwuYtu9XQF+9PgmjRCWg3PBc+Q/8
	 y9Rth+sZBSA+xT9llT+7ws/p71lmOZ/IfWq3QF/a1OjnrgWwJVwmbcA/F/Z7ZyND9MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663662;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=ZyIYoHnncWQobHa43tzFQKRCvKOQrSeb9qc+1kC1XQ4=;
	b=SA/yKNtUvExIBcuNrUJdcQ3ISRTDxDGhPRWsQuMP26hc0M5YkA51pPgY2IJV0Dy1XAZr
	 5jyP7KJ1mf59aMK5Sof30e4Xat4mvRYcJijlG7c+iSNbAjHYAiLXx3AmsGcy8sImokmLL
	 de/o9Ahpb9rI8kKK8Utwq4Pl9hyniOL4e5/7jtz73V5B0zKgykiXZUXjFihmLeMeE3kwO
	 1Tky9rSyUGdvf5QcfQJA7URIwQd6/Scm0xFgPLEI5HCl0/nPFiMtErSa561SbQ2/OSkoK
	 9gPBYkpgMVg2iTXMGbPgv3Nl+i5FVY96a8/Orjj6p3wFh3kX9EcC2bt5xz8cd4+fjbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YtLwDYR3;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=H2+ybV8s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14715606A31D;
	Mon,  7 Dec 2026 17:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YtLwDYR3;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=H2+ybV8s
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FBLu4444985;
	Mon, 7 Dec 2026 11:14:07 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=ZyIYoHnncWQobHa43t
	zFQKRCvKOQrSeb9qc+1kC1XQ4=; b=YtLwDYR36yOMwYjh6Gq5spABKveGxZKeyM
	NOLPitx7wNpEqpApsHkOqFHdC/V1NoMhvN+Vc//lkyG5H2xMNGrl8ju+ZjvMeDl6
	XaKSsur4AYeGBaYaK2K3osGY0637PjuUFB6EwqW8qiMImp1Tu1F5LYy5oFBAUpqN
	ycANracE6eWAbxVl9G2NrBimJv8VqyWV6XAAzl72tIPy0tasYUNGfTBne37kZ6+v
	E30fD4BB3zTbHKcrF1t32dpUhXEmBtvTpQgFCvMDY1eq8VVik6VrJ25Zzd48H1xU
	Aybvj71eOXONSg7Vqd+T7WCFb789ZNMQGVitDUV8dbtzqLb4bNmA==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023077.outbound.protection.outlook.com [40.107.201.77])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb2r8q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:14:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gyDoECv11vZL3+/6OTKkhVHKGcdT/DQh5m2AwmmEwc3ZEzUQc/6wpBQmnGY5Sd83H7PuxY3pQu2SQJ2L2HNJe1j+4ZLC8D74Jy56/RqGzBulAwvYzo2WFaGYz7W9ZgH7jJwqqmvOX1jnR9ObR0Y3u9VjzxXuQFc5T7M+pXFgxONXZUkkXnJNnGYdf4YgNrtDnFRj+2EC4aIz6aadHvdIqknrabfM4KGtUJszIPIC3sxw+eQKIs8SIfdBMmosIxkRERtUfJrSMAvNF5zDwIDMvZ2VDXhyG9uOI+eYEWNHKX9ZCAdSL83TOpLgpWCW0o+7Wx67cXuXbEF6hnm5Nvsppg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZyIYoHnncWQobHa43tzFQKRCvKOQrSeb9qc+1kC1XQ4=;
 b=X8GUXo5kldpDMg/Qvs+3jvuTjenXH9l46igQ5xgY2FtPe1c3LEeYaLVQtom3xnejOgJuoIBICalSSFr8gvhZhWCNyIo+45UHWC3nxEuTkYZ3w9I2yNFJh1y+zsHHa9j43rWLT26u79oWDhsOoVos4KYn79O8KmJDZNRUFAr7kxhUptKgSUGaC71LZrrY+8d75G+phryypjTlMWTML6HeHOofCKLnWav1px267QcG+tN2oXNvUK8hQQjV0wkX65pXnGvNXWutCvKGLi/umUYBxmeu8A00plJDcBUeRAqoDQQXD5jlye+IYm6Qgn5hs3uN08E5zia1Dd9nELQ3UDdWxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZyIYoHnncWQobHa43tzFQKRCvKOQrSeb9qc+1kC1XQ4=;
 b=H2+ybV8sBy8Cfuo5E6qIKHgXCpTVrYJ4ajL5IVVAqCAuWceiGlTIVnL2+RsGzZKE5/WfFbzhAFqZo0SP8cGW4ghVrGpW/5buqUnlFXKdKmid/zW67+oQkBOSh1hQOEMjLSSehLbjHSXBmn+szy63GCjlco9yrlk6jGBJGntGSKM=
Received: from MN2PR12CA0023.namprd12.prod.outlook.com (2603:10b6:208:a8::42)
 by LV8PR19MB8323.namprd19.prod.outlook.com (2603:10b6:408:1ff::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:14:02 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:208:a8:cafe::6c) by MN2PR12CA0023.outlook.office365.com
 (2603:10b6:208:a8::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 17:14:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 17:14:01 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 80BEE406540;
	Mon,  7 Dec 2026 17:14:00 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 5EDB782255C;
	Mon,  7 Dec 2026 17:14:00 +0000 (UTC)
Date: Mon, 7 Dec 2026 17:13:59 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
Message-ID: <axbpV8Q/W2OhXvQw@opensource.cirrus.com>
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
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
In-Reply-To: <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|LV8PR19MB8323:EE_
X-MS-Office365-Filtering-Correlation-Id: b862e7fe-91dc-4671-2748-08df54857d1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|61400799027|23010399003|11063799006|4143699003|16102099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jTxCuUyyV6MCaWqYtTtsSZpYSo73VH0bk+OE6eWuOoXMcWeCcZRYegxSaJq/fOLSPsm0AGN8fuQnMvX7aGrrrf98Ri9Drojgbw+4dv/tObvx7+COxTICy8QMu2WTUUPU4K1RUpstuT5ViYVZMdcegZxACQAStKjxNHGnTGJUsrRZRaknOwEUgzoD3lq7CCn+q1VerClWAyqzmiHdXzaeqchXvtmyrL85mKrokXADqHIG7YdIIB+Wh/Z8s5+GUxT1z4LVQ0Ua8WrwLjvDTuvaODJNqeUEVA8I/lgY4ong9OiFIZ4jJCO/O4z4U31+Tp3IVFWjT7q2HXfhvIONA4ds80IvrqSbNlsNeE9pjLTlrF8GUWJJr4F4SVUu2gu35Yom3oeANnFehuHXLfbHTIY+pDby8v9D6Nel1PimL84CyhUfFEukEse0624fHIqOr4dVzopIAOohr6Ap0FfyBY6Jms+ifiSItq4FKlGoI3M4fqS1Ncg6LwyMZCE3XPDtZuQPnAx6mD0xRhoOINdkYFfWnNMWTjC7y7s39hpyai9lj29ww2RRYej4WXGr14VL9mjtOkxhYVBcg5j09GKi5cWhVUCpLfzsdFs9Itx+A8TmNTr5NtbBCFp5ahZDu3bhHMCDHx+xL2kOFjlf3O3R3NM95IgKTiUCJXrfFx9FI/1kYEkWHrr2caMbpm5qht45zNSgkSh2+yHesOS5Sf24Sg6+OQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(16102099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EM3n5gS0xWAtThT7vQuVV6T5Ueiv8wTr1A9fY9wvlM+ipB19/6UXvshyWv769TnqP9WfQtGGtFwh42xUarFuQLbHseaWZN/4pU6lpROeeECc0SkTCyP9Y2lZnD6z43jnlW3wAC5GHXFUUNKhB/Ew4mLi0bL8z389EcmDBjZaLSi5fDoBEn3eqZyZWs8wzEnjzKThP0I7xy7+SKhNiIrnF1vp8v/yiqadCvZ2WC2xg0wbxhELRwW8LBEGtAO/Id0fWfyWXYxjS/HZKvta4MT5I3KLJOXkgwfG0yPaTued82sc03SZtLkEqRwD0wBds3LsjMdwhonIcUgaEXGqch9cX5Yp266IAQgGrRpr1xACj/AR37P2P89YYgNA6BRbATHZSBWQ12SwBlImgGOqFHV2GlY+MlG8h4gkYf60o/FQVO7KaodKZYM5ZYZRLYLAuOEq
X-Exchange-RoutingPolicyChecked:
	ea+aD7+qgtIlJBY6+fqmO5JBsiH/NUrPV9GWth62ccvxvFUJWCjYYcDPKr4Lt6sUa8M9TaJzC6oQhIRgvaCmP0ISgEDjYW3XrRYyVYbs10uHwDleM5YYWhS7E7kjFs5U1HHSnonyVmNffIW3V7rPbH67tEWREpkPUBo92XGh1bS4dOw9PlL4f67/9i65u6GznStrMY5eMWEGhMfsx96Bll6T3pZyyXA5BnZumzBuT3FqJp8M6rXmk5/d5kcp1cNzRXtV6p8ZGahxg5ShXxUM9bMsx4jRnPMrqYZYN9ZWjm3hOmS5Ax74ahlBKR2HO2nhU1uSpnAxKu+d+oOn5Wrf6Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:14:01.4209
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b862e7fe-91dc-4671-2748-08df54857d1d
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR19MB8323
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OCBTYWx0ZWRfXy5kLKzN8SpUi
 /7lo0nv31cStnNwKhrGZ0smnem5kyixUP4P42WJzoPgy3+wiPlDgtzj4RAFTXoQLA5Pg22Gp/Nr
 /hG5TQCSx8aUP1jaGdVdA3HoeBSHpcI=
X-Proofpoint-GUID: r-axVzz95b3jvsAiswnFT2nt2yWt5cDC
X-Proofpoint-ORIG-GUID: r-axVzz95b3jvsAiswnFT2nt2yWt5cDC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OCBTYWx0ZWRfX5wD5kJzlQQJc
 gq3pdnBUp6sj8SLSv1hZTT1kcbRcEUzaZa2oAjUm2MQpHaq/kkI9JXP1BRFz0/86jxQ2uGCH6Qp
 xfuZC6pCViw4iMZN8OlXTxX3evmxXMV9+b23tYLEHNj8O6ZgFSJMCfB4BNFCqX2G4gxkyidDCW1
 +cmtf2JMea0VGdAtfwK27WoF625b3LL06RZLeJNnYe2yWIaAotNpZIU3Jl/J+Mrsa23WVVKnXyP
 7fw6L8WIQJE4LoQovGoSZBhDZX7K+Udp+xDQrpG2iURH8LmETyGExPlxfih/9sMI/Yt9jypNnmj
 rt5a3bn84forpeY8BDRJyWNdsb0gaaAdAcD/+H5vVShgWd02khb/6OUKrAVNVKZ7ew//uQcGDZV
 zOCmUPI3B0EKxWSVLGJallvabH1ouOnjX3LlOiFEtyJWDsIG/BYgUkV5Vi0Hc0M1LYSdX9MPXgb
 vIcP0OU0c/Rf/MvIZTQ==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b16e95f cx=c_pps
 a=xM6D3SEWvNmiLvDWDyWGGg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=Pr9NaSYePoSMwPdb_cUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Sat, Dec 05, 2026 at 09:29:07PM +0530, Gopi Chandra Sekhar Reddy Kanala wrote:
> + * @core: Optional pointer to the device-level SDCA class driver owning
> + * this interrupt information, letting Function-level handlers reach the
> + * device's ops.  Left NULL by drivers that do not use sdca_class_drv.
>   * @irqs: Array of data for each individual IRQ.
>   * @irq_lock: Protects access to the list of sdca_interrupt structures.
>   */
> @@ -67,6 +73,8 @@ struct sdca_interrupt_info {
>  	struct regmap_irq_chip irq_chip;
>  	struct regmap_irq_chip_data *irq_data;
>  
> +	struct sdca_class_drv *core;

Yeah I really don't like storing a class pointer here, the SDCA
library part of the core really should be independent of the
class driver.

> +	/* core is unset on devices that are not sdca_class_drv users */
> +	if (core && core->ops && core->ops->post_jack_irq_process) {
> +		ret = core->ops->post_jack_irq_process(core->sdw,
> +						       core->dev_regmap);
> +		if (ret)
> +			dev_warn(dev, "jack post-process failed: %d\n", ret);
> +	}

Would it be slightly better to register the IRQ manually
using sdca_irq_request() that way the driver can wrap the core
handler with the extra handling required, saving the need for the
callback. Might need a little thought as to if there is currently
a good place to call that from.

Thanks,
Charles

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232609;
	b=gjAltW/ZXRqIlsNDvX/a6sva654YWlcnfYn9jA7oxIjZx4vkIHQboR45Q/O7AQYx06DI
	 Hr522qEBpysAd0hdFDkbIQpL4AEOT/c/P6QEMSOcpF/g5/7I6COeNhqJZ3TfKgrRraiaI
	 efo/OVv5ehn7e+Istw2uQqjcSBfgVlW3zG9meA0TbjJ+5DssBDTZDTBz+vdGzR0OTEE4G
	 g8c0z73evWhZHvVAGIkE8ZwxZ7mpLCfVTkR8CyMsXb4v0rYFUEDRPaxz4d3YKkFGWnTi3
	 JBiEEG3BJ0RITZJViqnHPkJ6rVAsleTYkSql+kHoULyanmYhd0e5gqfveWE9pXIzDKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232609;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=puX0JfG7pd9Jqfc03xR8hcqzgKDI+WCxDxVCSZ+Qf9U=;
	b=zwc9LI4z86OoXb6yJabgzQJj3PS701cSZmy1G4P72wJ12z5PMAp5tpw1KTQv2YKUwuXs
	 vJIyEBVXo7fM+whFIdCIuG4mkxhgpcAxzIYaDMyKAZN3Ypq0XYjGDYOWL0nsioj7t9gEt
	 zj53CIEvBWX8to2FDH0+y0TjtrtGDmVX6EfuPicUYUXOZs0QObysFe1slGS3JUr6zdVhm
	 wO/RDZrBIwG0QNSwuu2AdnxV/O04snOwRJmPhmSgLOX4zKUwUJzNHDSwvBuEKhT73gurj
	 jRn3yxe0Ywq0Qcx4HRYb8yl9CqFuZEwhD/1mWz3Wt0PCvugBN0W43e1p49+a+AN5Xfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RyFZZwg4;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=UI93NepL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93344606A32A;
	Wed,  2 Dec 2026 17:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93344606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RyFZZwg4;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=UI93NepL
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FrnYk1660005;
	Wed, 2 Dec 2026 11:28:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=puX0JfG7pd9Jqfc03x
	R8hcqzgKDI+WCxDxVCSZ+Qf9U=; b=RyFZZwg4D8t6dP8n6/AIm5wOjOJkTeAogz
	rdL3Mu/3po+rIelN7qsF9M7gRF1XHnXRctIKeFhCiJoFPpLb3weHBssCFNaTo/Oc
	zy6bmRqGTuwxx/z9cG4MZCF9tx/dR80illY7DTdUVUr+lxlLaFZ9PU6V8tdPvMMc
	5IG7SVkxeeE79nrPYVDTulUXDBIZE9wp6yCwp7PwFb04rF7/SCkrNL5rKhkIBLKy
	vw3XFMY7zpnqSNDB0zR95oiVn3gAFr95cFwkon0jeOsZIrIVvJ0kh54f3BZY5fFb
	UDMoOiUk49X2bOyBPqxF9FPXNzf5KyNTYp+4eed+2tHSS6RTWtMg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022120.outbound.protection.outlook.com [40.107.200.120])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vh8f4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:28:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkPhCq8Wj2JAbiTkjkQwH2SNUlOMHbHwL0qbK4DcWDWROuIX/y9b0mpMCs9u4BEk5kk7TjGpfOSW5vqnmH6EOJjR016Bq3U/1IagLHmlDEdPMG/em3hRxBanTFtVtGroQpmRCTNCydxOLgh2QF/qjeE389IAPDUeOe8UOzBJhgvpaJ3EHnG7e8nCN7ScsHTcH/X6WJ3Pg9Hsy+nGH0qsIbWag9jKRfaaT7pYHsXYEUJr/iETX8z3AX9a4H2BWnSI8sA/yWS8UEWpXh0EAqUpwaFHYcpDYjc2P10u9s9EPMvAMfbcY9wQT3qLCimbfY8t4axMmJtckhqdTNud8ahN+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=puX0JfG7pd9Jqfc03xR8hcqzgKDI+WCxDxVCSZ+Qf9U=;
 b=qvJqLySXZLyK56SSxCwKB0jaKYT6gf09HB+T5lPPTMu94yhLXhPT2eVnttmTOXOaDQxN5/BxUVgiNkAmWELJiGKCa4JMiscXJIkbASwMy7GTqKfX83w7ERxFXMQLhgUpLqxZMRH3gcMgEowAkItel/r7ByeTKnoBDcTHDDbtHW/JzDifrT5rnvV+wRVUCZR/nMmW/r0FLpQ19vbsK2viDVhWXuLuCUuQOHCjiP2SbM327embZnZs1Icbrsp0Hh2R8nVkvPpo1t2Wvv86V1MSlj9PMnEgc6uMN76b7oVWEVfdQ7byNVNS0jYKaWcHzEin7Za6lOKp3yA9FWdbdP+SMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=puX0JfG7pd9Jqfc03xR8hcqzgKDI+WCxDxVCSZ+Qf9U=;
 b=UI93NepLcxItHF+AvZhNdCWiSRXNhjw8Gu1OlUCVX1cR4WwSrVXUJaaTStAdCVpPK1pe08XMpIIXyFApSw3bJwoxcQb0e2cM9xXk9bFAARe2kPqPCyV09chKVkI1F2OxfV0ap3K6PVj8axg64OmxEsM20RMsX34Z1yudXYYARg4=
Received: from BN9PR03CA0109.namprd03.prod.outlook.com (2603:10b6:408:fd::24)
 by DS4PPF9BC25AE20.namprd19.prod.outlook.com (2603:10b6:f:fc00::a36) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:28:46 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:fd:cafe::4a) by BN9PR03CA0109.outlook.office365.com
 (2603:10b6:408:fd::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.7 via Frontend Transport; Wed, 2
 Dec 2026 17:28:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:28:45 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id AD60E406540;
	Wed,  2 Dec 2026 17:28:44 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 950BD822552;
	Wed,  2 Dec 2026 17:28:44 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:28:43 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Zhang Yi <zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
Message-ID: <axBVSyG8Dp0xFnO9@opensource.cirrus.com>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
 <018844e2-adbc-4222-af55-e4e956818016@oss.qualcomm.com>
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
In-Reply-To: <018844e2-adbc-4222-af55-e4e956818016@oss.qualcomm.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|DS4PPF9BC25AE20:EE_
X-MS-Office365-Filtering-Correlation-Id: a8d86c13-58dd-4aa9-ae7f-08df5099b80d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|61400799027|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|16102099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	qNjalvHQxvvEZAutlMdBpPYnyDhjLymHf20FysizKuK2ee2ZX3mFBKM5ZjmtJV0ecLH1MdJmntZeZWFeYvEspICGtkD99poZgFC57EG6TcOI+v+RbhfZn4H9n7ZrEoO77/hGtl3oFg1kwKfbGxYScfOJRknrQ0GcP3GNt0uRC23tjpOVNiQhhpEjfdKQPdD4nujWwhmiNYsjEPVxai2UDd8u9J7vPHASjoTgov5OTb+m9bj6kM6Ti995c0MU5//S3NyzSw7Khm52ktcMuKgAOSaCjRiGDNLH9XjlJSqfkI6es6h0LTSy5IaGM2siAOgSy9GCjx/a7X0ysYMhEhzWJEPmpABWkyZKNkB0G0kCpDChLzTiw1TOmH8YVU/dHVykqv3Kn+5PalxZ9iHedkrA9BtoHwcp715mMsgimQFAMSIdbswNACRlKurGzH9gxTzghSF2A8uGvomVPGkz3x3PEHllIe1/U/I+kKmCy+dDWUDuM99XYlOTYC1140E0JDf2bfmSCEKcwG9y15xoWMuyHkvqBb7xK7l8LJTHDL7Wcva/bVsJyBnF8u2pTrVUdfkk9M2KzyZVqZ576JX2rMGg6dQ3jBdKowm2khTjBozszDFuMjK1aZeKDC0GmO9KAfH8dls91+C7yKdRBM8CaItVaYFz6KHTfXn/KrGtCyFYfdjhJyzcElXPdNLla6YUe/g9DOHzHELqHEqy+PE+4Ln5Lg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ojNUd7lzgm2ksYFUcOJTPbwizy/wnCUs5diONiPj5QLVXbLFhHeXEaXKIiCbaNzWA4BoClEz0WFnKx1dkYVxXDjhWzMj/74kCp158pP0paypyP5l+t89tGuZh9bHkVEYoTdiTXDXODhntUMGftfnI0L7z+RdW/31pmbsFsVXKqREvilz7FWE0WKLp6xoiR4zgQRIu2OGaQO8O/I6Xhzd3qLufAILwAf9r9tD37DDt9mlkfibfoyGuAboV47loED0/KlF044L3tiv6s5Nj2vux8Vuru+fgn05KWudeGqpQyLQFELdlmWItwP6F1PkS13NLZuBI/I9nAocxYu4pBpEGED8RDjuNMihQt2exKoMoPq8HfC+Ydk/mxQWnlPv31GvMeJZLj/a5NgL6ux9PVEEbt5geQJAGNX01umYGxT/t4FYrC0MmizUONMQNeQPu8NA
X-Exchange-RoutingPolicyChecked:
	kgTcRxQ/wqCfcTjv6LvLaL3Q5MqZGDB3eIib9PEeGShss/htuDJTasrF5klHJniT/hWZotexPJHn8YnglGPjnEb4bkuaKhugXg53aSAFP9Z3PuDDy3KOyRQMltohESK/EzegZ0lvFYsqVzJmjTl3JQEEfaWg3HL6OedSLejxWt5X/fFKZMky0y1eezNyeBsgz6jjuedVeRT3ZTHgIx8oS+SgF9vtC4dznK//d4W/Sq3+be0+d7QbPVh5kMrjZe4qZDDUE/ECjCkI3soFgCzp5ii/vKEdwk4gxVs5ERm21XL6/wTMHJqny+GaWqumYJ9kzoQa2Deir19HLsaGFu8Jew==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:28:45.5885
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8d86c13-58dd-4aa9-ae7f-08df5099b80d
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF9BC25AE20
X-Proofpoint-GUID: UDCcrLlTYClQHV1XdmwIiSyhkksRzhMH
X-Proofpoint-ORIG-GUID: UDCcrLlTYClQHV1XdmwIiSyhkksRzhMH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OSBTYWx0ZWRfXztYLa+QXRi59
 EznLgsBlmpiXkpOU2Qv/fwWQiit7bHRUBpohgQWLrnZD+fRs3lWZr3y3fp04MDEnZVK0mkt4j2N
 X4Ya/vymjYu4tA0wf2246Xs/HWDMUGY=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b105552 cx=c_pps
 a=3SCk7X9PwWHtu4c5+rqWlQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=PR4QaUUBWB4gnBkMUwQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OSBTYWx0ZWRfX0lL3nAckeRFH
 4XCX/zpmZqNq6Dw+59ytyPcY6GKXdfoNowu5mnufEbqRvc44pVW8Ni5xAZ801gDoTY6LedlgTiF
 XL3KJK1foWXf+0DRJ0pSw/04KWyIfjtNBCehNOMYJ60C31Y6gTkhz8dxmM+gtba7kkBxS7QkvkL
 YiU9eBWKwVJrFJXytv7PddSPyV+3UG+Xsueuzn9ojEAviVFTl59aJvG942tXQF7AJcMpVlqGlq6
 jcI+E04zP1ewE8858/uOURO3tnE6z2JQjiEnP/FliVr6Ien7d+UtHta+97EhkvCkq26pONB4r0n
 H0LZtti2q13SM5MJeNsj3gONVoQqQfdPPGuARe6BECgP6siMckqbqr6FhuFEjTrBqPzEMjCQBVY
 TNUyTXi/5hzHygxXfNBpO2Q9hYpmQ+PTM2Ql2mGc51WRQPZPmsWrMG08Y0vztRJgIj0cjxuVhnk
 gJY48TJroC5QzfCCqFA==
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 02, 2026 at 10:03:09AM +0100, Konrad Dybcio wrote:
> On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > 
> > cs35l33_i2c_probe() enables runtime PM before it registers the
> > component, but the error path of the registration does not disable it
> > again. remove() is not called after a failed probe, so the next probe
> > warns about an unbalanced pm_runtime_enable().
> > 
> > Disable runtime PM on that error path.
> > 
> > Fixes: 3333cb7187b9 ("ASoC: cs35l33: Initial commit of the cs35l33 CODEC driver.")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> >  sound/soc/codecs/cs35l33.c | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
> > index 40a3a7449a66..f3d0843fb5fd 100644
> > --- a/sound/soc/codecs/cs35l33.c
> > +++ b/sound/soc/codecs/cs35l33.c
> > @@ -1245,6 +1245,7 @@ static int cs35l33_i2c_probe(struct i2c_client *i2c_client)
> >  	if (ret < 0) {
> >  		dev_err(&i2c_client->dev, "%s: Register component failed\n",
> >  			__func__);
> > +		pm_runtime_disable(&i2c_client->dev);
> 
> Let's instead switch to the devres flavor - devm_pm_runtime_enable()

This might lead to unbalanced disables for the regulators. A
naive implementation would the pm_runtime_disable() to after the
regulator_bulk_disable() on the error path. So converting it over
to devm_ might require a few extra changes. Happy to go with either
approach personally, but less simple than it looks to use devm.

Thanks,
Charles

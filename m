Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.133.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243999;
	b=RSZCC1vLfjnkU36uUaIwVYTK+xAtblRWj1EVTA/2zjupTbb8qiw+KFjdQSL2OuCKaKet
	 WSQAbJe1R5Hk8iQ1DaFcWYX+3MBnlqEUGDAQ/rKgisXITQ2mSDgO6cTTZxtpkcOP872xU
	 n6rQAoifRvLlj0m7XpQDCHs9HivZcurXwSBih7ltA5rwOspe0E0t1rY5REdeUKHNS+oLd
	 awl9BV/ALWqQ5O2MPErL8N/CXg2ebtOgWW6jABbhTGgnakwXkc3UEQ7t1HcyOl8tmcvZT
	 tFDbpUxHIYEc1W7eTzDbSgcuyXPX6yqdPkaioF9A8xCcEeN4M3iqnhSFSKvgwudQhDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details;
	bh=AUvLDq9C6nOLQky+TTxVGN/OiN8/4/S2/UEYhzDesQQ=;
	b=FxDaqyDP7MFgjLVeWgwvc0rW5Jw4dtWtc2wVfia7tjEJxYsgUNTNTC7db0fPlyRYEgyt
	 GrSMlWN3d04FrgnNakw/i+L7MFSycUyhlJiQLmMzN4USclppSS0G5hFcpuxdZejtfgBJp
	 V856nQMpFFBm8SRJ6zkGgKSCfHiKPj+yj7vjSqTz5poPtl20McNasNt8YAMHOlRtkYHv/
	 fIBagVX/ssbZYy/BLRk7PVw+7EpdgpyBBZ7GTL8I75Mk1qwZ25t5LelUU0rzGoF7H7ckD
	 0kbCBBJHcw+YV8d/wkU/foU7JGODtS0kUp6fWjm3vhbrvlEG0QqvRXkddRv/sH7snng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=Dell.com;
	spf=pass smtp.mailfrom=dell.com;
	dkim=pass header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=Oirvihs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.133.20
Received: from mx0a-00154904.pphosted.com (mx0a-00154904.pphosted.com [148.163.133.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E233606A31D;
	Mon, 14 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E233606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=Dell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=Oirvihs1
Received: from pps.filterd (m0170392.ppops.net [127.0.0.1])
	by mx0a-00154904.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UMfQ3097569;
	Mon, 14 Dec 2026 05:26:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dell.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=smtpout1; bh=A
	UvLDq9C6nOLQky+TTxVGN/OiN8/4/S2/UEYhzDesQQ=; b=Oirvihs1IAxDXRUS+
	a4yj3RcAVCZ9gziYRhav7y0lkUxSYRPPIgdfFCbWnAoNreTB40M9vW3GpvA40cQQ
	MbfQAXKLrBpBndOUDN81tL3LLUsAgXa3x6VknCc5dbFpBgVpqxM2Bv0Ii/geRPYy
	yXeNpT4HqV5Ti9l8Ma9SxajKPkE6p705UBrAhBxZ2GSSNpqxA1w5IjoHbL7gFATW
	Uk556ZCw+mdLXxjDSgQlblp9Ats2HryQno6CPOk4rVdbTbHfqcg0zgK82zoF3048
	v1pnAuo4ocrOFruomKDJNA7N+ijpuMtzX3cd7WlcbyTETCsolPsIc7hKeUCfk4T8
	5wLeA==
Received: from mx0b-00154901.pphosted.com (mx0b-00154901.pphosted.com [67.231.157.37])
	by mx0a-00154904.pphosted.com (PPS) with ESMTPS id 4jh2a9n9u8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:26:16 -0500 (EST)
Received: from pps.filterd (m0089483.ppops.net [127.0.0.1])
	by mx0b-00154901.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9Gjsl610694;
	Mon, 14 Dec 2026 05:26:15 -0500
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010023.outbound.protection.outlook.com [40.93.198.23])
	by mx0b-00154901.pphosted.com (PPS) with ESMTPS id 4jjdpegu5p-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 05:26:15 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XzOb5mVO/8Tlna7rexaHmnemn2mlY7P9St1SPijLrt8aa4CTFfgiaM+eQ0ED/w0PFzjMspHG05Vsy27+U7AbykoxktEdKj62cyI12ETk5C5+KiYp6wuzf+/Ntcce//0nZWDQEHdt4QADlPwSx4miL2VZdVq/6/xUdWrXJRz9kAOvneeId86IEh/+rS+bp47fmc7mz8gQC3p+Um2HDAVfBlXZXsbgAYw4YmqmMa7kNO3h3KBKXwmmjd2LIf/K4g6obJjLlRlybADo/rmEMzrvfUHUwD2YZkq3APftCo7WAjyjIvVnGEPfT+2aQ/8hSXeyqgDNjYLWm4VtOkEzjlCyNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AUvLDq9C6nOLQky+TTxVGN/OiN8/4/S2/UEYhzDesQQ=;
 b=DiIpKSu1xk8xhVYR4uNqluXxBGSxYdWQpa+97+yTdkoT2G3mJ8JFfWEMPQk5tPqN1eGFKJfhmXpmCbU0xLgkAlCaS2HrE4YiLqft74cMPSzw+ovA3tagSRXoZBfu/2I42Q35iBanR0ZPgfuUYO8Zu7FEJpPSA05LlKqDOg4OgTh8QE+Fbq9t3Q5N4OwamJnwiZfbVZc+eotyLW1cRbR8m14Q5OmieaWZzQbNnUlQbn4X3xGNHLy3LSr4XvHNJkCzb4+7cMask9Fl1INCBUs/D7VK57vLwGO/oABa19MYHPSrh7+OwXdpMAjjeU71wwWgMy3yvYgU552wAlb3WsJRCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=dell.com; dmarc=pass action=none header.from=dell.com;
 dkim=pass header.d=dell.com; arc=none
Received: from CO1PR19MB5206.namprd19.prod.outlook.com (2603:10b6:303:f2::21)
 by MN0PR19MB5969.namprd19.prod.outlook.com (2603:10b6:208:37d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 10:26:11 +0000
Received: from CO1PR19MB5206.namprd19.prod.outlook.com
 ([fe80::1814:bf75:7f13:8880]) by CO1PR19MB5206.namprd19.prod.outlook.com
 ([fe80::1814:bf75:7f13:8880%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:26:11 +0000
From: "Harsora, Deep" <Deep.Harsora@Dell.com>
To: "Mukunda, Vijendar" <vijendar.mukunda@amd.com>,
        "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
        "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
        "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
        "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
        "Prasad, Prasad"
	<venkataprasad.potturu@amd.com>,
        "Saba Kareem, Syed"
	<syed.sabakareem@amd.com>,
        "Limonciello, Mario" <mario.limonciello@amd.com>,
        "Gong, Richard" <richgong@amd.com>, "N, Poojitha" <Poojitha.N@amd.com>,
        "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire
 manager support
Thread-Topic: [PATCH v2 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire
 manager support
Thread-Index: AQM+rMSjzDvgqhJ3+8YBQx2UgY6N4rSaDhdw
Date: Mon, 14 Dec 2026 10:26:11 +0000
Message-ID:
 <CO1PR19MB5206C4244187810DA4EF8B7CFA502@CO1PR19MB5206.namprd19.prod.outlook.com>
References: <20261117080239.918428-1-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261117080239.918428-1-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_ActionId=91673689-b587-47d2-b263-77c0bf1c8984;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_ContentBits=0;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Enabled=true;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Method=Privileged;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Name=No
 Visual
 Label;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_SetDate=2026-12-14T10:14:14Z;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Dell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR19MB5206:EE_|MN0PR19MB5969:EE_
x-ms-office365-filtering-correlation-id: 0b4aa115-8325-46f9-e70e-08df59ccacbe
x-ld-processed: 945c199a-83a2-4e80-9f8c-5a91be5752dd,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|786006|22082099003|18002099003|38070700021|10067099003|261022075727099003|261026140227099003|261022113327099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 pVXei2GDKm0WIirq0Xv9q+V5ps50khCcroVXYv8StPbKbZ4Xg3AWLYLRJp0zhr+yZ3APBZs5EiHGZ8OlsDCfHCucrQCti9wv/9yHKbjyEbtMjX5mGGtGGQJZh8V6on4ikXAYFOjj2XxuMVIRMEBTK5vrheM9C5u/RnqcukwyJObQFHuOGxuLlP1rGHlMP+oGrNU60gx/oCzhf9/Tg2J6cIV27EKvmNbw0CDaSEmOEJzlq1CikrATTen8jQHBpigIJ6aUZq77UOK6T7HHWELhC+HUWwCUDLc78UflwRJ1704GdKPfrII9IeyKb6g1caSeyPNhnfD3xTM+UHqtKiCKN+2Dgqfz48OmL0WageA0YEFIkQ9qXoKCA3o15p8bO/ZVNxtTXbOqHI4L7lxMDCQXZN98we9jj6/CEa4enCyyWnG4dRnzOr0u7XOMpbWaU+aHMzMP7cK3mQuGSHt9ETTB2J2tgy6aq4x6sXWbrvph/Q2wEJh0yB23XgZP5WzXMEM4nWliuhQgN+gYT/emxBMGxgsPanpbvcht9H6meM4wbqw9VZa8gpjqq0MEw1oJE5H59g2NZQlZB3EHN0FDjwS366ymbn1j1gcGio7W7vRMxGOde+rwZPmFl4ytPyS4PGdTTHjMeCwwOE33rMgnwLhrYQgWy4j2KxSkPwhGOo8hBO+crKPvQqc/ftymL+j9BQVD
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR19MB5206.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(786006)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?KhdqwtzvUViqEXamhAqzNRmsOHPz0ATySWFhXYWPJCMP4N5Ud3dbwBoJk6a+?=
 =?us-ascii?Q?QSkBRnMXMDHvQdaetF4BGLgs6GTyFSOH8bMELHi4WeVZA2RG8LrXTAgzlBjG?=
 =?us-ascii?Q?A8lIp7Qu5cUV7WtBLsgjfiK5K4TzepASVtC+U1rX1Jopoz42ACHB5TF2l0tb?=
 =?us-ascii?Q?tesWuanA/Wgyy0uj7ZRICoc6/DnAk0ySKWbFhIQM4uTZ4phCNL4X3tAOk/CU?=
 =?us-ascii?Q?iUl9QWECqpmccxJ0CAFBzsXM9c3rkQPnjoJ6cgdtPEB4bGO/eO5jvxG2LOCa?=
 =?us-ascii?Q?xQNvDSU2McHieq0mAGovaujTz/sm8fs27av1xqiZi35+vHlXX2K/YTiywZuH?=
 =?us-ascii?Q?Q3r8MZlszRuEeXVHBvCA1O3izBdw25qHkN84MD3oO6Nt1Kcfq+17zVXj5F7p?=
 =?us-ascii?Q?Pjt1BHrt41BQtQgjLgMdAJKQnL0clSGZndTTlNQhtPPha5UW0MqtzMisNFKs?=
 =?us-ascii?Q?9BDspGvt3X7sZG69jJVmnlfYmU41moasKUMJveWOxQPYgELWSRyBI9EJruGU?=
 =?us-ascii?Q?wSzeXm83R/N9NYckphOAw2w7lJbTZqpFdWM/02gqEpL1eQRIf5s88P9oAYpf?=
 =?us-ascii?Q?98Eesv+c9AWVYlOpklaNxwCqrgVfc2HRLyfzDxKxzMIXO6hFrMfKUBNmv9ak?=
 =?us-ascii?Q?88BrvGRoz5N7y7sZ2Joy8wrNOPIfzN6pxViFX9ML0MxfSf7lF1GmtZJPdu5g?=
 =?us-ascii?Q?7nN52JXTbsb2+dOaj9JJx96TtcHc2C4ZAXfTgA07lrNUd/7tvGLcoRrNQtpI?=
 =?us-ascii?Q?URv3Ty0pwrYKYJnCrZmhWyOgenAQW4e0MWTGiQPiUppo15c+84RJ44NRE9Hd?=
 =?us-ascii?Q?lN4roH1ci/FXgXJrgGnB4iYGxN7O9bHewuEs4aKngdTBDvyr8T9wczaZXNex?=
 =?us-ascii?Q?DqqNB4GwzI0rmFIrun4Pk/gSa3Z3F5YrxqTnv4M1BqXt8idmyKwQ2vuQdTgd?=
 =?us-ascii?Q?Ef7uollyzL6WJvHZr83xSbale8XVK5V+0yusFTDOedxHvTFKgDmMVeZEDIM8?=
 =?us-ascii?Q?kDNNjfbFZ+ze+xi21d4k2ndyB257C/72SUFBikegDsZB+1Iu6z8VOhDN3DY6?=
 =?us-ascii?Q?8U3bkDyL5gwFyGtKyJ3DqcbSfEBTP7lfE4ea/qSonS5ccJbPRI5pdzb01afm?=
 =?us-ascii?Q?u0qsAA19XOqz0bPrJ+IBhdMH4RnJtoB57W0CL+S8XbOQfEewR3KS48TNUDVm?=
 =?us-ascii?Q?nvVPQcyY++0EaqxMKy30mQon81ZqFEuSqzAz9dnjw4dtdj1448ClmB1WSDRG?=
 =?us-ascii?Q?z7RczSPKvDcb9sRuOt3iBoCAlo5dscZeBCVcW/i1AqOrQaJkK5Uz5792HF8C?=
 =?us-ascii?Q?ylLx4icyTAQalyIiFkS9H3+KyYPiUiYG3JMCudLlA404MfMHKX7fn14vnToc?=
 =?us-ascii?Q?2ajSSnfWoja9Fp5MGFz4VD2MkFCvHdlfr5Lny7nNWvMPf+LS9I9K3Hbmylpq?=
 =?us-ascii?Q?JhLrns5bZBdKUtg91AJcuCpEUTb+PXsEQlSsneQtJryUDEhCMlwPdsmDx5xf?=
 =?us-ascii?Q?Vs3zTAus4oPz/l7RrLGjDpXv74tGamvne9W0PvKrdNIAjeFw0LEIdVHARdfE?=
 =?us-ascii?Q?vfCKjhQpAdhH+jyLmvv8FBOoaD2ktQagYUQ1S7Enh7oXIiAMgL2gosqXU8yB?=
 =?us-ascii?Q?83nYQQmcNJawn1Bquw+mDM6EU8NNuW1Jo0CLg/MnQ9FDbVfxPzuarZ9euku9?=
 =?us-ascii?Q?Yzp/OsAwJIUM/n+5LMVQZrNfwD63vSyZ4Ie4sLA23oRH20aodQHFURHarWOI?=
 =?us-ascii?Q?bVRn3BiYMQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	LteCBSVF4kESsjkhIrdHXErSa+vrRfVTTeUkAr6p17iDSvtz1/GMGcXjTsmKa2Njn7A0IGjT3Cd3n2fjD8juuXRY0wZZrkOX4TObByTOsJ0PI7Xes4H6r4zWV7O8GliqyndGIMZSYSncg0Jx/k0BfcfNwEbNVtG5ykETmIbxJDn4VBn+Zt1J74BT8/stEwf7CJBIv/7cIqDJ0wHR1jOCe8GYgkRT5K1EMKf60QSgRFeRc90V2yQHLeLIbbEuJsdp49GjpmVijp7Aj2F92jXODqNwsyiOMIcfBMNdZBKIRrCOrPiIJUn9p2ZJhXJLpCZ08saAzDSd75i2gUDPDkw9sA==
X-OriginatorOrg: Dell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR19MB5206.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4aa115-8325-46f9-e70e-08df59ccacbe
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:26:11.5673
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 945c199a-83a2-4e80-9f8c-5a91be5752dd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TI8IVM3dpUSelrhNpbO5l4E2DDOZrsoszCSxLVf8bcj8LfMPsCZwP5o83yJ17bQMf96obypXS2WVHKVNCOkYnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR19MB5969
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015
 spamscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Proofpoint-GUID: EM9UeIinPosghNpuu13JLKZxtwWWE3ci
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX+5QGmm8GFW0k
 MO0kDmqz01ddYcHeuQMUmZHhmrMTjyjjRorfzXSHFwNw0fKZOrfWkvwKjvR0+1clB7S35Jlq0v4
 G8CpXq07MrUeqalpIU2n6DrjS0http0aPXM10oUIuCIRxBtmGegnBAQOP7kgpzfPxiPN6MnFUPm
 AlJWTFF5/pF4Uvm71Gb40lZ/XEDMHiYRcvkQCqTsbgBcaTjUKE04NWtgr6+T6iUVJSVVxMiiAuz
 RD2qKqB+7WomcLMHJTCsjbcpeyUP5tTQHNfxnGua6+aZZ+tG4v5GE+CafenK+aWBa7hA8+xKt97
 vOWfuwZwfxREDUAst+7yx7UVICsEB+wA0uvwoUoUcn94ngO8yYfN6QSPO9p21ld0ZmqFM3a2+iJ
 USL4pUVgwq2AxQC+/t/NPf6D47TOA4IcrqTrKgcEVKeKaHby58PK+bYNI4mgkXAugXaqiHUHoNb
 B0ZlEKglIigOvMEOcTw==
X-Authority-Analysis: v=2.4 cv=YNwKWhGx c=1 sm=1 tr=0 ts=6b1fc448 cx=c_pps
 a=Z2e5DKjA+8LiMDv5v6mwwA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=6gNNCFAoQcIphELLPWWu:22
 a=m3zZTHMLHbwB7Lmtoed2:22 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=QyXUC8HyAAAA:8
 a=iLNU1ar6AAAA:8 a=Q07Ewp6d9GC_koL5U0MA:9 a=CjuIK1q_8ugA:10
 a=hlJyneSgMmFPbskH-t2w:22
X-Proofpoint-ORIG-GUID: EM9UeIinPosghNpuu13JLKZxtwWWE3ci
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX09xrd/ig5dwB
 pmFt4JuTJa3o+k3mGG6ZtW6Vna0Vz3xbj9l4oUckIkVTEAW78y1FAo8K0X0DOem6DzxkmdAtPbg
 X4sUjn1woroySj0GAb2eqnPn5DqaxPo=
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>=20
Sent: 17 November 2026 01:32 PM
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev; Basava=
raj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@=
amd.com; Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com; Richard.Gong@a=
md.com; Poojitha.N@amd.com; linux-sound@vger.kernel.org; linux-kernel@vger.=
kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Subject: [PATCH v2 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire manager=
 support

This is v2 of the AMD ACP7B/7E/7F SoundWire manager support series.
It incorporates review feedback from v1 and rebases on the updated fix and =
refactor series. These revisions represent a significant hardware evolution=
 compared to the ACP7.0/7.1/7.2 generation:

- Up to four SoundWire manager instances (ACP_SDW0 through ACP_SDW3),
  compared to two in earlier generations.
- Banked registers on the manager side for clock frequency and frame
  shape parameters, enabling seamless transitions without bus
  re-enumeration.
- Dynamic clock scaling with both fixed frame shape and dynamic frame
  shape selection, enabling efficient bandwidth use across a wider
  range of bus clock frequencies.
- Extended sample rate and bit-depth support (48/96/192 kHz,
  S16/S24/S32) and a broader set of supported bus clock frequencies
  compared to ACP7.0/7.1/7.2.
- Up to 22 DAIs per manager with 11 TX and 11 RX data ports and
  8 TX and 8 RX DMA channels, compared to fewer ports and DMAs
  in earlier generations.
- SSP synchronisation tag propagation per bus transfer, required by
  the ACP7B/7E/7F hardware and absent in older revisions.
- Shared per-platform wake enable control across all manager instances
  with software serialisation to prevent races between concurrent
  managers during clock stop.
- Separate wake and bus-event IRQ paths, giving cleaner interrupt
  handling compared to earlier generations.
- Per-revision IO pad pin assignments with hardware-required restore
  order on D0 resume after power-off (ACP7B, ACP7E, and ACP7F each
  have distinct physical SoundWire clock and data pin mappings).
- Custom bandwidth allocation with dynamic frame-shape selection
  across candidate clock frequencies.

The new backend amd_acp7x_manager.c plugs into the hw_ops dispatch framewor=
k introduced by the refactor series. It handles the full driver lifecycle: =
IRQ handling and slave status processing, port configuration, DAI PCM capab=
ility registration, host wake enable/disable, clock-stop suspend and resume=
, and IO pad management.

Multi-manager synchronisation (GSYNC) is planned for a future series once t=
he required design work is complete; the existing implementation is structu=
red to accommodate it incrementally.

Two patches to generic_bandwidth_allocation.c are included: one fixes the h=
width computation for the skipped block-offset slot (a correctness fix rele=
vant to any user of the generic algorithm), and one exports the bandwidth h=
elper functions needed by the new ACP7x compute_params callback.

The interrupt_enabled guard used by ACP6.3/7.0/7.1/7.2 to prevent new work =
from being queued during teardown is mirrored in the ACP7x enable/disable a=
nd IRQ thread paths. The corresponding ASoC-side patches that guard interru=
pt_enabled checks in the ACP7B/7E/7F IRQ handler are not included in this s=
eries and will be posted separately.

Changes since v1:
- Rebase on AMD SoundWire fix series v6 (23 patches) and refactor
  series v4 (11 patches) in place of fix v5 (25 patches) and refactor
  v3 (11 patches); all context lines and base commit SHAs updated
  throughout.
- Patch 2: treat IMM status cleanup timeout as fatal: replace
  dev_warn() (non-fatal, residual bit comment) with dev_err() and
  return ret.
- Patch 4: add missing return -EINVAL after dev_err() for unexpected
  acp_rev in register_dais(); use local dev variable in the error
  message consistently.
- Patch 6: extend amd_sdw_clock_stop() wake_en_mask dispatch to cover
  the full set of supported revisions (ACP63/70/71/72/7B/7E/7F) with
  a default returning -EINVAL; required because refactor v4 simplified
  the existing code to a plain unconditional write, so this patch must
  rebuild the complete dispatch table.
- Patch 7: revise pad_fully_torn_down comment to be concise and
  accurate for the ACP7x context; rephrase interrupt_enabled comment
  to describe what the guard prevents more precisely.
- Patch 11: use WRITE_ONCE()/READ_ONCE() for all interrupt_enabled
  stores and loads; move the interrupt_enabled guard to the top of
  amd_acp7x_sdw_irq_thread() (before register reads) so the full
  IRQ thread body is gated, not just the schedule_work() call.
- Link to v1:
  https://lore.kernel.org/linux-sound/20261108213520.3570680-1-Vijendar.Muk=
unda@amd.com/

Dependencies:

This series applies on top of the AMD SoundWire fix series (v6,
23 patches) and the AMD SoundWire refactor series (v4, 11 patches):
https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukund=
a@amd.com
https://lore.kernel.org/linux-sound/20261117071927.830373-1-Vijendar.Mukund=
a@amd.com

Tested-by: Deep Harsora <deep.harsora@dell.com>

Vijendar Mukunda (11):
  soundwire: amd: add ACP7B/7E/7F register definitions and revision IDs
  soundwire: amd: add ACP7B/7E/7F hardware backend
  soundwire: amd: extend ctl_word_prep to set SSP_TAG for ACP7B/7E/7F
  soundwire: amd: add ACP7B/7E/7F DAI PCM capabilities in
    register_dais()
  soundwire: amd: enable host wake support for ACP7B/7E/7F
  soundwire: amd: add ACP7B/7E/7F clock-stop support
  soundwire: amd: add IO pad enable/disable for ACP7B/7E/7F D0/D3
    sequence
  soundwire: generic_bandwidth_allocation: fix hwidth for skipped block
    offset
  soundwire: generic_bandwidth_allocation: export bandwidth helper
    functions
  soundwire: amd: add ACP7x generic bandwidth allocation support
  soundwire: amd: add interrupt_enabled synchronization for ACP7B/7E/7F

 drivers/soundwire/Makefile                    |    2 +-
 drivers/soundwire/amd_acp7x_manager.c         | 1162 +++++++++++++++++
 drivers/soundwire/amd_init.c                  |  365 +++++-
 drivers/soundwire/amd_init.h                  |   13 +
 drivers/soundwire/amd_manager.h               |  297 +++++
 drivers/soundwire/amd_manager_common.c        |  146 ++-
 drivers/soundwire/bus.h                       |   10 +
 .../soundwire/generic_bandwidth_allocation.c  |  129 +-
 include/linux/soundwire/sdw_amd.h             |   17 +
 9 files changed, 2124 insertions(+), 17 deletions(-)  create mode 100644 d=
rivers/soundwire/amd_acp7x_manager.c

--
2.53.0



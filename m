Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796278595;
	b=FHYCi78oecr2uMHzjtI0qC++Ia//ho5lxUPsUlI1Cjg6lwmjxC5PcYC9HvWENVfzmvZF
	 +MbkxUfNuSVPD5Eb3tRIFV+ik0gyxfs0miqX9uuosR+zhncx6POTc0gcRwKaq/2xiiVW5
	 VQzlUD/J2EHCZu1vQ9XSmD7F/NssECvZxV6Eyd4p3smsmR2Dy+n3519fDlUNAYYPF6nQU
	 ZyQtdsloDWDFKsT5jNnWOsJsuB7x7TvUS7izJn65oqvjB1M8s1MF6HnWungry6iIyvFV3
	 iCr5pNgOUp69VJyt2JM2jq+2oJzL86ID5pwWytrSM7oiKJ0iEJElAKpNCx8rBA3h8Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+QjT2IQYRYNk/1oTL6fi1J3lp/i6a3ZtBg2PXfwqA9c=;
	b=0A4j1vx7wHc26FCgJqHVcEpnfCCYo7E5H3sqqhDgjl1o3DYUCZxbdCcvfvEMtAEmCSID
	 bw8ovQzSUCbQg1BxWH9G/ilIptLzyD1uAuCb5hrf50EsSpM2FxiscBh/+rP75xYl9SoV6
	 UXWN88u/eFJELYKc64D/J/Z7CcLxCDnYFWseXsNP7EBBKf9pXt3uI9xYHMyGCyoCcYS/E
	 +2p6CrMSrPkIfalInADAiC4vEhHO5ZL6yraKPAE74UOYDU8f5+jTd6SCJMnTHYoA30+5L
	 Gsq4gfEmP8GKER1+PayzAkRB9oARPeIkv2lwbAXl4mneUoAJrm3u/HLBvgVstv5WZLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XtsqR0RC;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U7LrNOhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396E1606A32C;
	Thu,  3 Dec 2026 06:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XtsqR0RC;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U7LrNOhH
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336dx8207335;
	Thu, 3 Dec 2026 00:14:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+QjT2IQYRYNk/1oTL6fi1J3lp/i6a3ZtBg2PXfwqA
	9c=; b=XtsqR0RCesRavk9zyHsbT7Q1TTFuu5yxosDYQv3UbuVm2xvmGtKnemIlL
	WasHz9HXfJ/k7QTbCKspvGojBY8NQl9A6uG/KsnCROVxiTrynJPz5wKQh2XGdNZM
	hJytvXx58zM932IukELs6214CmWxwVea9GPNGWLqTqbRP5nlNuivipcSRgzYOIcR
	6qCxEUTu0nX5Ht291NNe6nhbL956qd0IIpiTlssWxvtrjPFpUDg/hcvp4fPliJKs
	2BhtzGeNAxTPrsxWjsz9XgQ6u9BOjSEDcBolu6czVDYcvGodW841eenWE+GqrvDq
	PcAfFDgqZ+X3SOHDRX7oecjcnfPmw==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay9411dp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 00:14:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dKHRQSndC63q+9UJ0IQZH0urOP3Mqno9um0xdZKUW+2TBvPe0b5iuyQ5+0M2itFTMe9wh6uZth6JmBO01/G5jwiH2PZlFSRG31boXRg83j6hu8xkaiKChUuJoNgsiGdbMk7/nD5OT2ZzXgiFLE0cfMcNBvrlZgxY53BS9zUi/tX3xH+tmkY7dGe+wtmKu/57WtUKmusXNy+QEDX3fQkr67xOhS6BeJyYcLAKoWjCAZVgiSSuP0FCwiStt3NK2jy3qEfEWH72aRLmbhWsIGkTxqQeFj8zgZRx8AJ/TR5JLzztiYOP8ig9qmk6JV0ZjOaANdm2TUuhNDrvSd7uNz1+IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+QjT2IQYRYNk/1oTL6fi1J3lp/i6a3ZtBg2PXfwqA9c=;
 b=o5JQ85QYX/U2qIRxG1lYkRdB3Bigzv20uTB+3GWETLF7TQXhpPAEgnZUyMLh3xnnLM7DNziuukyPjlgadPVPxU8JIGjZ9C9wz8ufy6O2TjUPfnEfcMCJkE8Jsj5900n72/dyoz9FpRWLe5X4HMwN7llgmYqyWrTVbV1p8kCqZjO8Ku03ZEzR4JJisTGEGwvGVGfXZK1Qp8py/Rhb7/urU5MF5oPxYpY8MrJpDQ1+r10pVDhxWYvcnyFHxRwrc4R8VQDvkbNpX6QMXuYG8csvMSVz4Yq8/ya1mLToL8JDJrUNfRRwKHW6lfMp9DA7VZ9H6efmpv8KbG4BHGLCzMBoIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+QjT2IQYRYNk/1oTL6fi1J3lp/i6a3ZtBg2PXfwqA9c=;
 b=U7LrNOhH+3Lmns78nU2O44fhhcJ8EKvK751YB0rK3J2sd8PtLFwrooU0a9th0MJ/Ht84VOX0vQgA1wCFkiWLsF6LcPDtihLNkTfKTwr2a66rhcPf//W4mz2HCnd73ajzY8xCSZKklOFNw2OPFV79lopioBFfmjF8l8QCp1raNKk=
Received: from DS7PR10MB4912.namprd10.prod.outlook.com (2603:10b6:5:3a1::17)
 by DM6PR10MB4265.namprd10.prod.outlook.com (2603:10b6:5:217::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:14:16 +0000
Received: from DS7PR10MB4912.namprd10.prod.outlook.com
 ([fe80::bd40:df62:61f0:4a58]) by DS7PR10MB4912.namprd10.prod.outlook.com
 ([fe80::bd40:df62:61f0:4a58%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:14:16 +0000
From: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "broonie@kernel.org" <broonie@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "ckeepax@opensource.cirrus.com" <ckeepax@opensource.cirrus.com>,
        "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
        "perex@perex.cz"
	<perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
        "cezary.rojewski@intel.com" <cezary.rojewski@intel.com>,
        "peter.ujfalusi@linux.intel.com" <peter.ujfalusi@linux.intel.com>,
        "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
        "kai.vehmanen@linux.intel.com" <kai.vehmanen@linux.intel.com>,
        "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
        "Xu,
 Baojun" <baojun.xu@ti.com>,
        "Ding, Shenghao" <shenghao-ding@ti.com>,
        "Kasargod, Sandeep" <sandeepk@ti.com>,
        "Hampiholi, Vallabha"
	<v-hampiholi@ti.com>
Subject: RE: [PATCH v2 1/5] ASoC: tac5xx2-sdw: add tac5272 support
Thread-Topic: [PATCH v2 1/5] ASoC: tac5xx2-sdw: add tac5272 support
Thread-Index: AQHdfZhD5NJ5zxzkh0Oz/+Ljz3d3fLdK3B6Q
Date: Thu, 3 Dec 2026 06:14:16 +0000
Message-ID:
 <DS7PR10MB49121A72659548C7D9BF3C41884B2@DS7PR10MB4912.namprd10.prod.outlook.com>
References: <20261126112023.29054-1-niranjan.hy@ti.com>
In-Reply-To: <20261126112023.29054-1-niranjan.hy@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR10MB4912:EE_|DM6PR10MB4265:EE_
x-ms-office365-filtering-correlation-id: 27d9de93-6336-4374-df7a-08df5104a8d1
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003;
x-microsoft-antispam-message-info:
 06cxuKytf3K5qQYO38EBCKpNbTgLk/ie9t78K4nexl8GunEvKowwRUcRtm8P8ab6hG6PskF5N+jrIncGv6VFAeqDFFlh8Cqpak/GQKlp2quRu4ULgoLgLc6LyXaSDiz8EfZpf9wgB8sSS6/WlTkgQ4S8rvfP5gulYG20TSb/szBXM2Jl8Vh0WhFewY6OmmapSFHpUnVv7KLgiT7UlxF1NRtofKbZUhtTnnBkWLPUPN5IioiBe4Pcaj8o3kelmUumNFPMORTDTilbAud5O6bAdz7cl3kPrN9Kn76rXtEb966sngyAAT0fcpIApUVmGIlpCht7J7zKgaJO57aYpuAZ2aycqBZBlpapcbJ6w5yL0wnItd/78TN1d7CMUdd+EdObYLPPNmQHPmPHANBuJ+nze7g8QfCsReYDJyw9EfQCKIAfg9NNCr5EOWyD9B+UaQUG83+SOjpOMdLio9STDuL6R+mxtpNs7A4OovK3sp2PkK9IDG345ES3PGtDLLhScAzuXyKGJD88CnqOr9VSfhMnE8x/yPFRSllerULhLFOFsx2d/xreSTU0qTWFVujGWDAUWyvAkq9HnJbkLPmLjusnbVWgImnqIgomkSaiZkRbHhr5FSM8ydPnPiNm/YGaPMTu44jTxz8pAMoJBzVMELpPr5vmJwq7dtYtIAOKJDZYcjqhGBTD01HAXNU+dCbKa/ej9TW0VyuhLOqWJm+VygqdhqqM121Us86oiONyD6yrUgw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR10MB4912.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?OnQOdwGwR/Ky0d0TnmBmlP3giC9ndRMeDInfWBWi2MXDoJDtT0NtrpLs8+ti?=
 =?us-ascii?Q?Ki/enh4hs3NK9OPps/OnwR5rICA5tcbT5FSuALvGac61XF/9aQG4ulYR2plQ?=
 =?us-ascii?Q?pyzCHVZNSFLOyWZmmz3lOltosJHmQCJeOQWRpxVt2tPsIQs4a4zJbQomZGBq?=
 =?us-ascii?Q?zyMGkteIcS9UiXHXbFZKz8GS2/xDRBD96GtYcYCFYQCcj+KBPt9KF3WutbpU?=
 =?us-ascii?Q?+AF6489X2F7mtdNBJKXPjL3CWLk+i8wx2HCElY50NtF6tb95wy2W3oJKM7Z7?=
 =?us-ascii?Q?IBnnq8OJXKVDv2FGAeNU/CeII7iQPZ60+N/dnQbHFDzAbN36axmatPNC9ynC?=
 =?us-ascii?Q?PHGhx7W3tUibBr9zG9EMV0AjQPmvvSvtCHjgf2TbjOO6sSZ+TZYgn59buMtb?=
 =?us-ascii?Q?pbPwonFj6oysqAIT+bG5FBoV+H+Rb/NywEwoVbr3+O3U3IXi/qbVQ9Ujfp1A?=
 =?us-ascii?Q?yFx8Sg6h4jnkFVaC8ACPmUC1Y0OpExMz1NQuMSsA9ACJ2GBcE306Uj8pA/kQ?=
 =?us-ascii?Q?fJtDzqakA6bQ3RzkyKYXHvR4RSuHdjZkIkYcMk3P1DfGhGyle3jMgo8/vAnn?=
 =?us-ascii?Q?NSWwkI6jzyT45MuHJd1nfa9wooMHargP19sqKyy1IePwPFkkFeO8hm9AIFDT?=
 =?us-ascii?Q?O0qokaGz4HMwoXIyDvBR38FDqoTc/V0Y7jP/VH7oHaTQo/V+EW5+x84tNeCn?=
 =?us-ascii?Q?HUg1tx+Cww8LEfC3+Eo0D57spiuJY8e5tuJvD26F0eqkXtxSvZQl0pKLl2US?=
 =?us-ascii?Q?WliB/TM2nPcBxR27GoRq8jnNwWwGUhWUAoog0FPwqCt5RTA5mtgzel1EqgEN?=
 =?us-ascii?Q?XGMJloVpsGO+3jKEJdrQdIR7OL3Gfh/O+LQl9bfok+FxlAouOc2z++QDWgdr?=
 =?us-ascii?Q?wWvwu+R9T8mw4sax8x1uTwatvIQnW0KGK9QxNZ5svx2a3kOmqExOLa6Q78tf?=
 =?us-ascii?Q?Mz5EW841NfMEnbTJE5knssSJLer81FRCH5UZezFLgK6RUeSonKmIH6gtpmNJ?=
 =?us-ascii?Q?hwdj7ZtoGKj3oVcbWdkBRm34bIQRX67TmM8HynALDbRg6jwbsPEusiTMWTpA?=
 =?us-ascii?Q?y+YEJgjg2BtjJU5Tf374G+HlPu7NWag7Z1vGaUVvzPz6V3k5EyYLm/q2yW8q?=
 =?us-ascii?Q?Kt6hc/YqiiStjcgKOIB6ssBhEI7KJaz0Oip6X/VEDYeJ8gmZHwwqdguO2iqv?=
 =?us-ascii?Q?6U9wH9VM3dY4tx9rXA5uugw3jFnBsu/aq3nz6NM7Z3ibzhD6743GxnEKvQ7c?=
 =?us-ascii?Q?1YgoCHhnpSkgwsBPuMEUf0GKM7PdBgmJDhfHlWHf107QCPkkIjLSSIHwLGgP?=
 =?us-ascii?Q?SZnEbjDBWr9Iy9sA7C53nzjo+ktb4GJY6LOjjNb8rKTB14trH3o2VFRzDUWS?=
 =?us-ascii?Q?fNpMQfEfz8O+BxT7K+TvasQ7IrPuRmUptjq9AcJ1RZ/980ykQsCXlBXL3ZRq?=
 =?us-ascii?Q?bGyace+woBsmQqSgYCXO7dY1fqiucGr9b6TTIYJUEBCQ3CsUZPwdJDD7FkAd?=
 =?us-ascii?Q?8GHjAG1GavL/el5emxRUaJTGZLwD+nSrJCKYIPRcY8IzPG0YmMEgOp8VZzzH?=
 =?us-ascii?Q?13S694ndtdF7uxYONWreB8KxL7VvNM1eEZ/R+QWHhJ1CZEgfswY1Oy/4nlp4?=
 =?us-ascii?Q?JufQWDFcXJuRd+HPui1NIZDSWm0Gn7zWTj5byntkfh9+Y/nBHfpjcIXnywyO?=
 =?us-ascii?Q?pbGmP+OSoeosXjpDXsWwhYO6WmNHlrrUO/cq03pYHS87gY38?=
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
	JPjc7skC5Fnz1Cu8yAFBclQQuUWG5QW6XU+yWH8Nd9boeaVSij9/T2xlPzC6o8YzXPlo4tr241c8D9jA97QmCAeYNc4UWwDnrdFsicDsmLw+GaCOW2Kq4FQOS0Z/LLoTDCIY8QuypErU1/+XsRGLS12CGW4Dp03E0gF5Cpm/jIlsbmGS5dlogJpJ19a1q8TRtOFwb/AY52fU6BKGegLLUNkaxmBtfx3oDdwDJWOaMyLQFx0PRenHFo3Afp1VLl333OOjZlDbyc0Q3/q+1UpQcF6hBMhm6SNcmN4brGa1NGJoUdC5FwIXeY+n2oRCaG6APbo+Y1TBRAkZEgiBNxXojw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR10MB4912.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27d9de93-6336-4374-df7a-08df5104a8d1
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:14:16.3898
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R+/wV7GEqJVWMy7xEIbUs2YcOrTCXrYNcR2uWMvkIe44J/O2J0qGjdDOaB8Bt5Bx7bxjvPCwThesmbIBqH0kug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4265
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNCBTYWx0ZWRfX1FkEMtEuFB3c
 ve5gz7+LeDphcABQZ5Z8gE+Qkf4dssXg2AmrDRsyuIqj/LYtzov0FLWbMpCZ/gC/nzaGvqguBRB
 kLXCOU7h3b/Gm1Mwq63eUPTmGlaY8pY=
X-Proofpoint-ORIG-GUID: 9mxPOLnGNgptR6QwZAtS9cuTfkUwCl8l
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b1108bb cx=c_pps
 a=vwzr6GK/qOZR+/kkcyjBFA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=8fQqusfQ32J_GTfDtVgA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNCBTYWx0ZWRfX/7jeWjR4brPw
 AIsFfBMXOBM929/5d5MrlK6F+9H316swCfUYkOkVuEMk1K313Gbkbvs85+IMicBSr6szQYJCu7x
 Z2GkUU5qTGiZU5aJyvTw9qwkxLcC5b5IddRIpKGijKMpaX9TvYG43ycbrdE5q2yMKMvOb1aPDiU
 ZYq7aft6hOHiVIhVChK+vJITBzkH1SW7lEBVpkCR+WEnJRXB9klxr5oq86djgR3X6Dhxqb0gKaD
 nh2RXa1dHDPgwBD1s0KC7FMi0KaLAZP2Zwt0k9iZgc08QbLm4DDuPveKa1Ay3qGgSBfT7i6zfb4
 3oePbIAoo8/td/inAU9d9jCvchGa73KoO8R19rOmHo7KRQJHfiMh15PSDkZeBHckQB/v7XEoX9a
 Lc8IiOGlxl9fNiN6lR7FiQhPeSrZQwaiS9gcfhaHqwrAf7TyPqyAwEAYtUlnD2wRsM3PuOFJkIN
 JL25EzfsQh2uERONVcg==
X-Proofpoint-GUID: 9mxPOLnGNgptR6QwZAtS9cuTfkUwCl8l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030024

On Thu, Nov 26, 2026 at 08:20PM, Niranjan H Y wrote:
Subject: [PATCH v2 1/5] ASoC: tac5xx2-sdw: add tac5272 support
> Add support for tac5272 which is a UAJ + DMIC variant with no speaker sup=
port.
>=20
> Refactor tac_component_probe() to dynamically register common
> DAPM widgets, routes and controls per part id, removing them from
> the static soc_codec_driver_tacdevice. This allows tac5272 to
> register common and UAJ widgets only, skipping the speaker path
> absent on this variant.
>=20
I will send v3 for this series addressing the review comments from the AI b=
ot.

Regards
Niranjan

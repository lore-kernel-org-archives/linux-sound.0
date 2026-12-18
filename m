Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556600;
	b=ZdfDpjqayvwnQMwEOFidtsC9tAqTKS2qxn5gtjJ9PfC+X/ZIEocWVY1UH2MqEkSLLs1c
	 +nxF2S3A9xCSN1nsKMc0q22EyvAOZ1Tdxj0yknNSnZmBDYdfoHmbF+fx65/SL6sLqO9R+
	 O8eluyEZU89R6A0V4tCy/f87YQYSAIqVFym1BrL6p3BEDWintPVsgiEdyfT29cVC4rm8U
	 MspMlKw8ionQM7RF3kl8osVQU+0D1ggJffsBvrdh9wuSb0Q/nACgS8fWxwf2b1FV3xQKp
	 fNpfA2C8ngjcC7FCHrYPN5CyvkvU4WZZ4CMiXGnGytGTtMPKFtaLnkrk5hLPlbp1dIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Qoda36niEHgzfKLe0xG+4nFb5IU4cLJ6//k4tCB2hYc=;
	b=u0/XdUSlmkz1f54q9R2dmtrHAoa3JseRMe/YkC6tZBLSBAIXD9gBO6fMaG5QgqeAxlzt
	 zK0lEr+4TjjZT7pDnFn3SpGBEVmioegy1W4rC8OjkPg9E1YH3s7nUszJq0AfdoE7ncOgI
	 rf95kslZUapNcskOF24IRrGRJzA/qP1iKFK5usRLfsGRtWyBYIkjbIl5fBVKmbsx+XKtw
	 HXMVw2UZ5zVoU2QtMPR77CsTY3RQWg7BXk8gdPfcdpvdbhDHbtYvUv+EUQti53YyAn4je
	 NEVHG2GTuVLmExXYg8AamBridNI9yDzjKhCAODfdQ7zF6VYVZdSo2bdeXLNDJqdk5bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccEbpTV4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D8C606A31D;
	Fri, 18 Dec 2026 01:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ccEbpTV4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797556599; x=1829092599;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Qoda36niEHgzfKLe0xG+4nFb5IU4cLJ6//k4tCB2hYc=;
  b=ccEbpTV4dFNXrsIaxbX/DyoOSLHe7tjswJrjC66F7WbqKhTTwi+q3Tdz
   qNbnpQUEn7KMbf1Nm2jkIjZvVH9ob420vMpIVR2Mebm1tlaWoKUYDW1qV
   pqD6f7EArpitWlzLrzDzwTllM94/0KC/thuw5Dbinq6o/MTQwh83iYwxh
   neYPKYIKUnofquqYOzhIFhQ1timl2bah1hW8wTC/EafrekAQGzUn8LFEA
   +Ra9+gmb8QL0IJ6kjX0YTly8bqcdgXhamR6qslgMLQGgYbAlNEuc+xUkT
   ycPtEmmQGdurcortBLMqgeI9/XCSVUWO2YyDozK18L2YTYFxgI4FAvkFs
   A==;
X-CSE-ConnectionGUID: C2K07mSIRDKBShhOd9g4WQ==
X-CSE-MsgGUID: VYDrw09cS9SfWDMfqmqvHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6771425"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6771425"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:16:39 -0800
X-CSE-ConnectionGUID: kG2qloLoTw+TeIsQQhPIeQ==
X-CSE-MsgGUID: pLRbfiGjRdusBYdya67cgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17978837"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:16:38 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:16:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 17:16:38 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.59) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 17:16:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=InnDlCaZJZ0+D6w/xu9+UnNQ1vRlU2ci8c4ovQuxfmIa1DRrL+sJlA9douWJH2xVpT7d5y8m0GNsKxczJP91TeX20pPEEO3MZhOQoSAMTv5Ic2pG5R9ghbhcYPJoABPaqm1LktzjcPLJIXK1b8NK5VYKJ+t11OawRdqygRZy1ebYRblzBbPhP0bYMSmmXl8x01wO0+LGkjkPZzL2mX633hTcCufLB3iwT1bP9ul2vdafpQwKyxQTptmesmhgTBQ3ce1nAVd1xmGEYVVMcn0on86reh5ySEQ4tfS/7yniyb8BXaZGI+UHLA3FCLIUFDf1mh/waqk8DXZywmpyvHlG7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qoda36niEHgzfKLe0xG+4nFb5IU4cLJ6//k4tCB2hYc=;
 b=XyN7UJ7g2B4ha1LxlDV+I3v26yQVFQh/33FDRl22QnKwX2Blxe2YkKj0oAMr26V4P7NIMThue8gyRLEnWWrzIb5oy7QkrYKd/ED+j2sKolbCZWphjYC3kXdg10N6GYsPV9xqGGaZm04FbQIW59pxqhtSxIh5UaDBrhpS38mrOHirxlLj8Cv8AWotx8cfzPChOmeMFaKDXr8BKb/3majzHYwkZG1vOe78iVc+gW91tGmbwaW3btut5xV9U75es8UftscAkCy3+AxvODkfQerxcThGpcC1aDptLwnCHKnd3ZtWzv8T+zfX28jxgHcsYXUmVjOhNeNc9C2FJf2rwLNM5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by CH3PR11MB8414.namprd11.prod.outlook.com (2603:10b6:610:17e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 01:16:34 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 01:16:33 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
	"pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
	"Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "Harsora, Deep" <deep.harsora@dell.com>,
	"lee@kernel.org" <lee@kernel.org>, "Richard.Gong@amd.com"
	<Richard.Gong@amd.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v10 00/23] soundwire: amd: SoundWire manager driver bug
 fixes
Thread-Topic: [PATCH v10 00/23] soundwire: amd: SoundWire manager driver bug
 fixes
Thread-Index: AQHdjhYyG1/fmBKuYUukH5buSQaaErdh/oMg
Date: Fri, 18 Dec 2026 01:16:33 +0000
Message-ID: <SJ2PR11MB8424D9612CDD62B3AB384A6AFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|CH3PR11MB8414:EE_
x-ms-office365-filtering-correlation-id: ae11eb9e-85d2-4a86-5232-08df5ca48e25
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|7416014|376014|366016|22082099003|18002099003|38070700021|10067099003|261021123027099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261022113327099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: wciok8yinse7/MUyIBnRx1E/xlpvqHGrs4YZ5BV2lCKFA+98rWtVS/4T1iibhMaxyVXcXCGb6vN1qc6yiaG/xgt1+izgb4WsdvWPUrWmti6R4f0N/ZYqkGhqDWf3rKQD7v6u9a/0DPRaBoKZ3gHBqUgd5kNSvXJy29pNERk3A2+Z8Dx2mgM/FUlwXJGXJCYNqMkPudGxgwUvK4o0NBdsfkEU3TH+Cogg5Sv0VKb46mPbIFP9NkYtMkmFHhDPW37KwIy7K409dtbcx3KimRXO8dfkvEt0PEkIf1Ytf4su0gCKG6yC9jFapisO04gelOp4/JdH+tWoLhx9nXRFugzSSf4RvP2tS9nC6CCsIsaynBq8cd/p8oKI+nUNJGFOCGLc0kzMOVPYqDM207i0eKocjbyK9tDcuWs56SngXaLvahsD2Bw9EzNu+4VJ3tg7xVMIwNIMeVNRERZw9PEhxb5lVlf/TSI26oCHUgoa+0fG9wplcvDxH5v/aCt+rPnHwcOsV+w04FGoatVa2+XulSJU22ielOljQlnOZRa1vPvhGc3v7PCx8H3ALQx+gVq1cN4qwHFFcInUSEepxCa9CpBz5QP+uNhCKZ0jRFrf8ZvmcgSJPlfj4cbL1ky1q0BwH2X5QKlrKsD4oRGh6rRaZUCQ2SNEudbWzN2HsLs9d2cdZSA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022113327099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XLwC49N/HUTr7D8El1+B+sLN9mtgK1RwKZmn4KhZRF5jVqUIWzHlfKjR1pq8?=
 =?us-ascii?Q?uOrIlzKTtObGa+lUO6iRk9lVLdQiDvBnJrwqixOO2AOPP14gwRqOrSv8OAde?=
 =?us-ascii?Q?gtjp9s/8+Zp9TZKlMpXjURixb1DmoR7JGhs7+ZD9P4KfCDzBQnPnblZuZsY8?=
 =?us-ascii?Q?a+ARlDpA6qVk5c8LRqJ11dR3ZtoGtY3SkTyBcFwnYhJFCdMs1xU6RTLp3kqi?=
 =?us-ascii?Q?nb1GoK7y0MbW7An9Yf8dyMR4JSiOtBl6tBEFI0+utCONu1GvbTnIfF0EC4u7?=
 =?us-ascii?Q?0riFNHKWKzp9ciXAp80awn1E+57V2cD0nUAo2cyI7011uYqPgmE4vNLjWagV?=
 =?us-ascii?Q?LoF0zcTOk/gIMLReJ5VumLCz+WDe4uJbjzUc526ftkoSBqi9qGOGBqx3rc0p?=
 =?us-ascii?Q?Kao8Y4oEgsuSo1zNVVdqK0yaP4/uFMU5m90s6tWJHBfd9mXF0N+EJZxezrZS?=
 =?us-ascii?Q?4gtutcBq4nZpL0ZWjKA4RnGv1OCn5c6zfIu+LUWH4vb6U+eRk16Pr4hQiAOP?=
 =?us-ascii?Q?Rfh30GkDgD6dlLz/zSazKmxt+urnT+w7sG/5Kdd7oAaWQx6PTJ+WH2vT1ROZ?=
 =?us-ascii?Q?Mq+8Rimvx48zAWAVw62/qfa8MLgpnrniTbsmvOD7tul+Sj2j5VTFBssD7h7P?=
 =?us-ascii?Q?plXzRZkts4CUoKZNIU+TWTI+mv8AC8GReSM1l5mwNxhZ3PiRop74XLLFP81H?=
 =?us-ascii?Q?vlNSzg2EOWTaCDUEzWYX+brDqRe0DIYzkTT9RPpaNB1RP7664Jca5EuU5ZzG?=
 =?us-ascii?Q?VRFGIhNEleohevO+DABx4oXQR1+Wr57BI0qHPp9LovH169h03GfCcN8Ao6po?=
 =?us-ascii?Q?JyqCKuTQOe51a2ER8daOcFhT5f62TnvK0xaSaHCVmY0kdZVJv9UaDKLif8XO?=
 =?us-ascii?Q?giDHhO6j3Tt1T6bD3mbRxXqvkhPMDmJfuzg6Rv3sfaiWEAw5QqliPk9LmQK0?=
 =?us-ascii?Q?a+9aDELJoqdiq6ZCWakN1PfDoR7I77Qc/qFz8aVD+xRc8cH75lgqxpOnnxXv?=
 =?us-ascii?Q?B4rQosImyQjww3fZJIwkTn4XVC1S0CBaIx734zFe17pQogWPwdkLVLZq4VZ7?=
 =?us-ascii?Q?RJ17TKjAlXo+G3OcYpI9kN/j/MJnE3ShiR1IJ/+qKIwA7B8sQHUPDU645tPG?=
 =?us-ascii?Q?J+DGsiEYLi+m/ls/oYT98vXSFi6IIhCwxmeIveX0uh9vtAZKYFbeKbz2HZXI?=
 =?us-ascii?Q?6Y0VVccZX/6bAVwY3jxOHu279ErS1yP0nf8dRcinirpyHAwppg3NC+H70ifE?=
 =?us-ascii?Q?Lw2X5Vi4vU8V9hmdj0gbiIXHdOf9vBoBPMrMLc4MWXZrIvd8Ts71cbi4iHHl?=
 =?us-ascii?Q?/8J+Sz3udow5dYVq2S4dnUp/wEjLrmRnq203LcJDcoEm7NlDAx2En+Nka1jK?=
 =?us-ascii?Q?s68av9lvjsT7v/4E8poPMxdYH/6idrqPfC3fwYaKH4nZBlp0p4NfvD0Ya5L3?=
 =?us-ascii?Q?Q90i2bEGQPtgkzxs68i6M2JRxvoxJ0uo+kx8HeQUJ2r/B0Zpfdix3wGjZMKb?=
 =?us-ascii?Q?s4PwY6WjpWfP86pkoDkqaDqs4MOegO7YcRIVfcY96PY7iM7MpayG+9T/Z931?=
 =?us-ascii?Q?8kaB7yOM+KIHB6V4xEazernQq41U7wpra+XWIULdMRJU5eR8LZj1Uq7r335P?=
 =?us-ascii?Q?dHJ8O3MdwigThLBxot+tntmIrPDDq3UZq7G2VxumtRb0VZ4V7K8fCb/HTINa?=
 =?us-ascii?Q?2s00Z4f7kQtG10BPo8Wg8+uDjcDtD7H4hGdxIFSgjIq+cpkO?=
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
X-Exchange-RoutingPolicyChecked: K10+vEI/yG0n+6i4+s8dfT808pnr3leiFQZAi2VwbvNEA58uROca+sjV+JlPHpRuhIhIutro2OXOIEKA2SaRyBz9ots3EFjUxL7/K9IG/G++Llg5W6Fc3+D3WT30+GoWDnAWVv4MQbsJQxmeob4h450zhYI9y89eMA0vV/xWLwjR9+ZZvxDJQ8D2E8pUUbrIHIi/wKamOk5ayktRp5YIyznR/kvnG86svOV344BUHvGRTBUCkK5ko3sjnNkYaP81EatHxUWje1Rbv4KVnMOsyEI2NLzMe9XG//gRj/rBdg4Hw9IU1e1bnxvgKEykyoNKUGBJXVm4oTrPUxbcx14iaQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae11eb9e-85d2-4a86-5232-08df5ca48e25
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 01:16:33.8843
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7rgdEVUxuN5t/1jLnfY7PKrK3HxYNJUqGoOC3gkEDC9/0Cqd8irDUxjoPOES4mqY1wTTd0VbLiAsigF+/fZDoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8414
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Sent: Thursday, December 17, 2026 6:56 PM
> To: vkoul@kernel.org
> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev; Suni=
l-
> kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
> lee@kernel.org; Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
> kernel@vger.kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Subject: [PATCH v10 00/23] soundwire: amd: SoundWire manager driver bug f=
ixes
>=20
> This series collects bug fixes for the AMD SoundWire manager driver
> (ACP6.3/7.0/7.1/7.2). The patches address correctness issues across
> six areas. Patches 9, 12, 13, 15, 20, and 21 fix issues reported by
> Lee Jones <lee@kernel.org>.
>=20
> Wake interrupt handling (patches 1-8): fixes reported on OEM platforms
> running ACP6.3/7.0/7.1/7.2. Consolidate pad register macros into
> amd_init.h, add correct SCHMEN/OE programming for ACP 7.0/7.1/7.2,
> introduce D0/D3 PM pad helpers, track full pad teardown across
> suspend/resume, fix missing wake interrupt and group wake-arming calls
> in runtime suspend, fix the IRQ thread dropping STATUS_0TO7 on
> simultaneous wake and state-change events, remove the spurious
> STATUS_8TO11 clear in amd_sdw_process_wake_event(), and fix a missing
> wake interrupt for ACP6.3 in POWER_OFF suspend.
>=20
> Command response handling (patches 9-11): fix silent widening of
> -ETIMEDOUT to u64 (reported by Lee Jones), cache the last successful
> PING result to avoid spurious disconnect warnings on transient timeouts,
> and add lockdep_assert_held() to enforce the msg_lock contract.
>=20
> Work-queue and driver lifecycle (patches 12-16): fix drain ordering in
> the remove path and defer dev_set_drvdata() until after INIT_WORK() to
> close a concurrent-remove window (both reported by Lee Jones), guard
> pm_runtime_disable() against unpaired calls, guard IRQ work execution
> with the interrupt_enabled flag using WRITE_ONCE/READ_ONCE, clear stale
> ACP_SW_STATE_CHANGE_STATUS registers before re-enabling interrupt
> delivery, and add explanatory comments in amd_disable_sdw_interrupts()
> and amd_sdw_irq_thread() (reported by Lee Jones), and fix *sdw_ctx leak
> when sdw_amd_startup() fails. Companion NULL-check patches are already
> merged in Mark Brown's ASoC tree:
>   commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
>                         with NULL check in IRQ handler")
>   commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
>                         with NULL check in IRQ handler")
>=20
> Power management (patches 17-20): propagate amd_init_sdw_manager()
> errors on POWER_OFF resume, drop amd_deinit_sdw_manager() in POWER_OFF
> suspend, replace the open-coded >=3D ACP70 comparison with an explicit
> switch/case, and fix interrupt-gate and work-drain ordering in PM ops
> (reported by Lee Jones).
>=20
> Drvdata and register safety (patches 21-23): add a NULL drvdata guard
> in sdw_amd_startup() (reported by Lee Jones), and fix shared-register
> read-modify-write races in amd_sdw_set_device_state() and
> amd_sdw_host_wake_enable() by holding acp_sdw_lock.
>=20

Thanks for addressing the comments in this version. The series looks
good to me.

For the series:

Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>

> Changes since v9:
> - Rebase on latest next branch.
> - Drop patch 24 (soundwire: bus: use pm_runtime_get_if_active() in
>   sdw_handle_slave_alerts()): posted as a standalone fix independent
>   of this series at:
> https://lore.kernel.org/linux-sound/20261217104236.3493427-1-
> Vijendar.Mukunda@amd.com
> - Patch 10: drop Fixes tag (the caching behaviour is an improvement,
>   not a fix for a specific regression); add commit message paragraph
>   explaining the CLK_STOP_MODE scenario where PING timeouts are
>   expected and the cached value accurately represents the topology.
> - Patch 15: expand in-code comment in amd_disable_sdw_interrupts() to
>   explain the ACP6.3 POWER_OFF_MODE gate-open path: STATUS_8TO11 and
>   STATUS_0TO7 are cleared and the SoundWire clock is stopped before
>   the gate is reopened, so STATUS =3D 0 at gate-open time and no
>   interrupt fires regardless of the MASK register values.
> - Link to v9:
> https://lore.kernel.org/linux-sound/20261124085033.682755-1-
> Vijendar.Mukunda@amd.com/
>=20
> Changes since v8:
> - Patch 24: correct Fixes tag to commit aa79293517b3 ("soundwire: bus:
>   fix io error when processing alert event"), which introduced
>   pm_runtime_get_sync() into sdw_handle_slave_alerts(); rework deadlock
>   condition to check manager PM state via
>   pm_runtime_get_if_active(slave->bus->dev->parent) instead of slave
>   state: if manager is not RPM_ACTIVE return early to defer the alert,
>   avoiding dropped alerts when slave is RPM_SUSPENDED but manager is
>   active; replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
>   for correct error-path PM reference accounting; add have_mgr_ref
>   boolean and mgr_put: label to track and release the manager reference.
> - Link to v8:
> https://lore.kernel.org/linux-sound/20261123170520.1380924-1-
> Vijendar.Mukunda@amd.com
>=20
> Changes since v7:
> - Patch 15: expand beyond the interrupt_enabled guard to also clear
>   stale ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 registers in
>   amd_enable_sdw_interrupts() before re-enabling interrupt delivery,
>   add STATUS clears in the ACP6.3 POWER_OFF_MODE wake-re-enable block
>   in amd_suspend_runtime(), and add explanatory comments in
>   amd_disable_sdw_interrupts() and amd_sdw_irq_thread(). Rename to
>   "guard IRQ work with interrupt_enabled and clear STATUS".
> - Add patch 24: fix deadlock in sdw_handle_slave_alerts() caused by
>   pm_runtime_get_sync() blocking when the parent manager is in
>   RPM_SUSPENDING; replace with pm_runtime_get_if_active() conditioned
>   on pm_runtime_status_suspended().
> - Link to v7:
> https://lore.kernel.org/linux-sound/20261118104353.331556-1-
> Vijendar.Mukunda@amd.com
>=20
> Changes since v6:
> - Patch 7: drop Fixes tag; the STATUS_8TO11 double-clear is an
>   irq-thread logic bug not attributable to a single introducing commit.
> - Patch 16: change approach to publish *sdw_ctx =3D ctx before
>   sdw_amd_startup() and reset *sdw_ctx =3D NULL on startup failure before
>   calling sdw_amd_exit(); update commit description to match. With this
>   ordering *sdw_ctx is visible before amd_enable_sdw_interrupts() so the
>   IRQ handler window between interrupt enable and ctx publication is
>   closed.
> - Link to v6:
> https://lore.kernel.org/linux-sound/20261117070906.803139-1-
> Vijendar.Mukunda@amd.com
>=20
> Changes since v5:
> - Drop patch 10 (return response on IMM status cleanup timeout) and
>   patch 11 (clarify bad-state guard poll omission in IMM_RES_VALID
>   path): dropped after review feedback.
> - Patch 2: rename disable_oe to needs_schmen_oe for clarity; update
>   Fixes tags to cite ACP 7.x introduction commits instead of the
>   ACP 6.3-only refactor commit:
>   commit 2c0ae8ef1e5e ("soundwire: amd: add support for
>                         ACP7.0 & ACP7.1 platforms")
>   commit 34b1cb4ec286 ("soundwire: amd: Add support for acp7.2 platform")
> - Patch 4: use "POWER_OFF_MODE runtime suspend" instead of
>   "wake-armed runtime suspend" for precision.
> - Patch 5: add commit description explaining why the early return
>   before wake-arming is correct when amd_deinit_sdw_manager() fails;
>   update Fixes tag to commit dcc48a73eae7 ("soundwire: amd: change the
>   soundwire wake enable/disable sequence").
> - Patch 8: update Fixes tag to correct commit SHA.
> - Patch 9: drop dev_err_ratelimited() calls for ping status timeout;
>   the error is already tracked via the cache introduced in patch 10.
> - Patch 14: update Fixes tag to commit ed5e8741b8db ("soundwire: amd:
>   refactor amd soundwire manager device node creation"), which introduced
>   the partial-init startup sequence that makes the unconditional
>   pm_runtime_disable() incorrect.
> - Patch 15: add WRITE_ONCE() for all stores to interrupt_enabled and
>   READ_ONCE() for the load in amd_sdw_irq_thread(); restore
>   interrupt_enabled in the ACP6.3-specific wake-re-enable block in
>   amd_suspend_runtime() POWER_OFF_MODE; guard IRQ work execution
>   instead of scheduling.
> - Patch 16: simplify to single-problem description (ctx leak on
>   startup failure); remove the concurrent IRQ handler race rationale.
>   Two ASoC companion patches addressing the IRQ handler NULL dereference
>   window (adata->sdw dereferenced without NULL check between
>   amd_enable_sdw_interrupts() and *sdw_ctx assignment) have been posted
>   and merged in Mark Brown's ASoC tree:
>     commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
>                           with NULL check in IRQ handler")
>     commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
>                           with NULL check in IRQ handler")
> - Patch 19: add WRITE_ONCE(interrupt_enabled, true) in the ACP6.3
>   wake-re-enable block in amd_suspend_runtime() POWER_OFF_MODE.
> - Patch 20: expand description to explain the redundant
>   amd_sdw_wake_enable(false) calls and clarify CLK_STOP_MODE
>   interrupt handling through D3.
> - Link to v5:
> https://lore.kernel.org/linux-sound/20261107154659.3358223-1-
> Vijendar.Mukunda@amd.com/
>=20
> Changes since v4:
> - Add patches 1-8 (OEM-reported wake interrupt fixes for
>   ACP6.3/7.0/7.1/7.2): pad register macro consolidation, SCHMEN/OE
>   programming for ACP 7.0/7.1/7.2, D0/D3 PM helpers, pad teardown
>   tracking, missing wake interrupt in runtime suspend, STATUS_0TO7
>   race fix (promoted from patch 12/13 in v4), STATUS_8TO11 fix
>   reworked to a targeted removal of the clear in
>   amd_sdw_process_wake_event(), and ACP6.3 POWER_OFF wake fix.
> - Add patch 11: clarify bad-state guard poll omission in
>   IMM_RES_VALID path.
> - Add patch 15: defer dev_set_drvdata() until after INIT_WORK().
> - Add patches 17-18: guard IRQ work with interrupt_enabled flag;
>   delay *sdw_ctx publication until after startup succeeds
>   (supersedes v4 patch 7 ctx-leak fix with a more robust approach).
> - Add patches 23-25: NULL drvdata guard in sdw_amd_startup(), and
>   shared-register RMW races in amd_sdw_set_device_state() and
>   amd_sdw_host_wake_enable().
> - Drop v4 patch 7 (fix ctx leak when sdw_amd_startup() fails):
>   superseded by patch 18.
> - Link to v4:
>   https://lore.kernel.org/all/20261026044507.2310694-1-
> Vijendar.Mukunda@amd.com/
>=20
> Changes since v3:
> - Add patch 12/13 to fix IRQ thread dropping STATUS_0TO7 when a
>   wake event and a device-state change arrive simultaneously.
> - Add patch 13/13 to fix STATUS_8TO11 double-clear race in the
>   wake handler introduced by the simultaneous-wake fix.
> - Add lockdep_assert_held() to amd_sdw_read_ping_status() (patch 4/13)
>   to enforce the msg_lock contract machine-checkably.
> - Add return response on IMM status cleanup timeout (patch 2/13).
> - Update patch 11/13 (fix interrupt gate and work drain ordering in PM
>   ops) to also fix amd_sdw_wake_enable() ordering in both CLK_STOP_MODE
>   paths: move the call to after amd_enable_sdw_interrupts() so the
>   unconditional interrupt mask write does not clobber the wake bit.
>=20
> Changes since v2:
> - Update comment for ping_slave_stat variable description in patch 3/13.
> - Split the remove path work drain and pm ops guard patch into separate
>   patches (patches 5/13 and 6/13) to improve clarity and maintainability.
>=20
> Changes since v1:
> - Rework patch 1 to fix the u64 return type properly via out-parameter.
>=20
> Vijendar Mukunda (23):
>   soundwire: amd: consolidate pad register macros into amd_init.h
>   soundwire: amd: program pad SCHMEN and OE control for ACP 7.0/7.1/7.2
>   soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions
>   soundwire: amd: track full pad teardown across suspend/resume
>   soundwire: amd: fix missing wake interrupt and group wake-arming calls
>     in runtime suspend
>   soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous
>     wake
>   soundwire: amd: remove STATUS_8TO11 clear from
>     amd_sdw_process_wake_event()
>   soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF
>     suspend
>   soundwire: amd: fix SDW command timeout return value handling
>   soundwire: amd: cache ping slave status to avoid spurious disconnect
>     on timeout
>   soundwire: amd: assert msg_lock is held in amd_sdw_read_ping_status()
>   soundwire: amd: fix work drain ordering in remove path
>   soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()
>   soundwire: amd: pm_runtime guard in remove path
>   soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
>   soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
>   soundwire: amd: propagate amd_init_sdw_manager() error on resume
>   soundwire: amd: drop amd_deinit_sdw_manager() in POWER_OFF suspend
>   soundwire: amd: replace >=3D ACP70 with explicit switch/case in PM path=
s
>   soundwire: amd: fix interrupt gate and work drain ordering in PM ops
>   soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
>   soundwire: amd: fix shared-register RMW race in
>     amd_sdw_set_device_state()
>   soundwire: amd: fix shared-register RMW race in
>     amd_sdw_host_wake_enable()
>=20
>  drivers/soundwire/amd_init.c      |  76 ++++--
>  drivers/soundwire/amd_init.h      |  18 ++
>  drivers/soundwire/amd_manager.c   | 376 ++++++++++++++++++++++++------
>  drivers/soundwire/amd_manager.h   |  10 -
>  include/linux/soundwire/sdw_amd.h |  15 ++
>  5 files changed, 391 insertions(+), 104 deletions(-)
>=20
> --
> 2.53.0
>=20


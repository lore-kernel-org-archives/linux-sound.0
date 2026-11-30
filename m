Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013077;
	b=vtJzPcSpffBi3HOJ09yJzstV7eAvIex4Wlg7oBbtoURV0+2EzHOzOHftHK3NlQpNcmwa
	 /iNVahr8tFoTzAwVrYmVuUt59WwTyxGMCTKLXAxtNJCN6aECSK3zmqymYsSW02YZjZgSY
	 NmdlI35mdy0WrhP2ywN29jfcj+sgsdTBEMX5hvYzeAWI+e+nIxrtbMnjIZJ5KVFZQ0uLY
	 09p74jbB6TvjjhCGGfndbr4qbGD/ehoawwsFwTmJ48bheoFQtgeZnlUcJFXP+UPUPK6W7
	 GEUD25xiAQVH2NJQ+N+hmd+Qthjiy3hOX8EZpV4LB4Ju1+C+J5KdOA9KBA9ORWUZhgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013077;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tkKKL8Lv7o+jX00LRrRP9lUGDciKfOn5Ue4cI9g7n8o=;
	b=JElgy/OKEXUJ4kW+QqQk/6x/1Q0j+V42Ksi+844IGJtpgTkyBkfNk2Q+p7Efuey7FOri
	 pUr9PJeP76h25QD+L7JrhjR3Vt3u6O/xmc9j6xF0Q+ASsEM1OIBaa27y6xT/hLMyNIng4
	 VDEAIyzEiORuDOcI8MlGJPn2Fj2M7ddrMJ4MJ76IF7TjrxOMPD9qgNMPc1AtLF9B5rIqR
	 O1JdXHZF4dJo/G/2O0UL4mIVjhAhi+ngRdRgEpcXPYp3SzQ1UKjcQx6c4GPdI9jfeRVRb
	 Qn/Nag+LhdroLT9CINR4xwTP2Xmt7+Yz29kXedi7VIsK/cOhpKJztXmuYY5ur9JzeIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CS7dIDca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010048.outbound.protection.outlook.com [52.101.228.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212F606A325;
	Mon, 30 Nov 2026 04:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4212F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CS7dIDca
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HejZFcygtGWKKCFQrYmekcozNnronrDaqCjj5y/36JTOIt75fTDxRYs2ukOkVeESwHTVeF4xkSsbZuVETAh6XNT9rwTsz7od8Fn3I3jgw76giuPH2NN6632/EYnpBFPQHJHnNCMoNomK/onnLGy0BEF2bNsZYXwO7aMWUB7u/kIcls6iog6TB66pm+5CYj6Ve5y6TY1i2ZwoDJE0oPa/7Zn3TQjvW8FORymI7Lfq9q6kTMoRCE2glP/vt40IK3GLvozXEyuLGDtvqlWSZE+IPCfx9+QanAx2ZXySy/NySFcpgngHAcNgdOcgrB8uquuWPC38KH2mRCCeK+Cb71Qszw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tkKKL8Lv7o+jX00LRrRP9lUGDciKfOn5Ue4cI9g7n8o=;
 b=LkfCIoqRcdAhEI1VfvsohlpFmglQOHSB6aWmNIC1/A2S93BjpUBS8OqfRSCG5F6uMPJ6liaWl8d9x6rpRx+mvkoxlGtj9m/y7vQMAGr/iSVq48RAOqcGZ5WehuVJJk5do8fGQQQGmy0ziqt0Hx6qHynwLmVksQ4oQgURhF5mwFl3UYCSMMG++god9mklo3kO3mwla9nHN9JHEfewUbCkJj8R5M9Ce4U14PZsSW8SjJwU7LnRtuKee+ipwwjUzAN6vUzt/JckFhlKFRwWg+TARMnrDddT9j1LcD5209Wnhu5qBmbzBIDOJSabVV/eadcRwUp/5CwoSUDRx3q5JExYtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tkKKL8Lv7o+jX00LRrRP9lUGDciKfOn5Ue4cI9g7n8o=;
 b=CS7dIDcal5/QeWY5DeesHaUwByv1tqyzF6krgj8Nqm0rakdLyLu0kwd33PuSLEN1AemPwUBFoZlzfE7w4jz+WRxqt3zdSqkihM+oQ5KuVN+jWXz3RqpFDZMF6V7hkwik6etI7khhXT1/k50URBymb+tuw5yKbATEdZgAdmNMrDs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB17932.jpnprd01.prod.outlook.com
 (2603:1096:604:477::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:31:13 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:31:12 +0000
Message-ID: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
In-Reply-To: <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
	<20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 30 Nov 2026 04:31:12 +0000
X-ClientProxiedBy: OS3PR01CA0060.jpnprd01.prod.outlook.com
 (2603:1096:604:de::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSOPR01MB17932:EE_
X-MS-Office365-Filtering-Correlation-Id: 089eb5e5-3659-40ee-e164-08df4e9ac3cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|7416014|376014|38350700014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	fNNF/imhyCk4q27wNMsXOByDDO/OyKtEay+M/7wrsVUOWCoQreUYXDngpuNPh103hyC1N3o6jxcFpGn3F+8sT44oWXtYHjVgFEMFX46+u9GJWU+0wS4fujBjxxQIwjldCwcYrOAlzQBfmbzJoh9jrvsj3dsy/WVGH1mrpQNXiqHcl/9Jy4JvPcYaEWeScuH8kpvuLYgtsAPh8pbbSQpzVncG8cND6ETunkFo3Sspxqml2ezExIKLZrpUlpaODH0wKle0PDjmebmRVzsYKZwOxxKnO2YLRnSVbUiWJxYerV1vJAxKXyu360JqC8ovSynrsuq1edYRV/8+HNqxcZurQ0YxYNlmfVtz2z2rcFM5dDpQIJk3qCPHwx73z++Ziu5xP2zIkoTpD/v1km6DJljfun0GPr3LdAYKIEZQP54UDhaSPMmH88tiBwfoiEDw5voiNcagVSAxgWLZ+qqbAjBBEP42mDB1+tDBDNT6Wv1xea/GRCWpizbb5VdS+e0MLMUIeLsiY3+c5rvAwcYLicvE5BUPumVl2LTqFhol3+ek0d2ENjncO1M2VqZwnyXRZTxUk2M7MIP4F9CmJT7DiSiWYtUEIZShEXEXAPPaCU9f4Kh/k+NWi8VklgeW3hSfhHIjfba5XnMNyMjFyGAmOu3Qg0pAEr+ZfN834dY+eS46biJg/wlgXWhIbFK79C5ZWmENS1TnRXm033masoeVOROPvFg4I7rqzaW4KbZLGFIHH2E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(7416014)(376014)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IRsThWuWP5JH4l1dJBdORMrBJ0a35Wn1ZaIQ6vk5F/9+J4pDkOBwHH7SAsvn?=
 =?us-ascii?Q?Z/U/0uzj299w1egG+U8jVb2akCs4dia5rUlzhVeHciZq2uhvhlUBR10rw4LZ?=
 =?us-ascii?Q?stALNZMZd446IoOk1GChwCSKASKjt5bNSB7BDt8mbQM+KFdZfhWEvIenfTWO?=
 =?us-ascii?Q?jI5L+/os/Pmq0u3xXDIfvf1OeTFHbgHFSQfsRi2+k2NDl8TXYl2nOru8c8Ef?=
 =?us-ascii?Q?bnj/z5TU0PuZ2PVijEYDK+iKq45yHgKsj7t/JhyQtu2CrRWNk/n1Yzkyshv3?=
 =?us-ascii?Q?xpA/xS64nrhURxflaB9kZyOqrXON/PztDTs+eUnmwVx6tGi+HAX8ywnnlVZA?=
 =?us-ascii?Q?BSzMVidV0Uf42HNgu3x2ZUVf3MxHH2B4DjIPGpdZZTvNeaxrALwLtTMTJ/Fb?=
 =?us-ascii?Q?6jeL3N7sS6jd5TAQ0vuvacniIf4TsAftlYtYqbhYar+22vnHZ3Av8PNvSftw?=
 =?us-ascii?Q?4ahI/bni7ruN65yOHYwBNC/Y9ZU4D70q3BHGOSRm8nYATXsWutoSsm0R0X8c?=
 =?us-ascii?Q?pZZBsZoHtBV11GAiPAdn66Uo5f5xMIFQfUtsl5KzU25Tek+5uUQq2qSYpCnu?=
 =?us-ascii?Q?T9qF0BGRVne5XcbJTOxgTVu2DkN5aZrupMiennxkTpiprvon59K3ps+lOG0d?=
 =?us-ascii?Q?LdWqAcNLc24zr8xT23juooxmkRx7wtLd8I9SrtD7LwZlyu6vm4zfD7XeAqu7?=
 =?us-ascii?Q?E6cLvZ4dEWt70Ge1IokY2Yb1OYYSSpXEJLTIAATOpVGT7tDqeW+1yt2EToYr?=
 =?us-ascii?Q?Ser2CJYjaFkQSV9WGcIUHJRBB3Lo0+FBjV8Jns7z/ltrCY+vfzkfwa1K+SIv?=
 =?us-ascii?Q?rYgRHXY48H/YjU1bcbLH3n7wNaTSMYEchiIowRruqTAxFi8shqqvBCtvMBe8?=
 =?us-ascii?Q?M510/2W2KOD2uzWJR/F0AsSQrC/6YIWge86aPqNMQC+/8utSxzVe4eCI4jAM?=
 =?us-ascii?Q?OCdvzpHohBX4qiTHsgzafhqcl7yVMVeVLY++0Z3dTW0k5BlTGcrC4K4PI4PH?=
 =?us-ascii?Q?PDYT/4EskhTPIut1OKA5jxYlQmlpMKbsQL4hvfY5PjIqUGr8Ai7dPbzap0YT?=
 =?us-ascii?Q?Ty9T9Zg0T8KMxT7DIsllnh1GOA/dxKMunvT/pGhXqgjZW/QrEc0YnvGMxC9Z?=
 =?us-ascii?Q?7FunrjYRoA2NBflKosEWz4Bhk+/Ak6bX3xnIYx7vdszfR0VeMit6+8nUpJOq?=
 =?us-ascii?Q?awl5x3l7Lp2jR+Q9bb1g91k8jc6F8Hfb6FSl+aR9Gcb0iqmWHA8maKv9C7sR?=
 =?us-ascii?Q?2bORLnGKkMo0b67YMHeBAmZZWYWhQlS8lEetxoCxqPqioO7Tj/VPBKC0Gj+X?=
 =?us-ascii?Q?V1dlSfqWgHoHZN60PSdD4H669uZfOnofvQfOJhK7Kn7guEXoT+xXPMhEpzEP?=
 =?us-ascii?Q?G5VagmdiozBsgmc7EzZHUjZLY/y7tO8WRjBbAvXr+qbxcOfqhgKahlzgv3A7?=
 =?us-ascii?Q?g1pIkHf+CtQgNgGt/GiOK+6No09y6XhPuoN/hDuw+JFv00Fs1kktuAeMjVyN?=
 =?us-ascii?Q?4RpU8ghNEvTfaCEZo0evbnqNmoc6zjMmCG2l/OjsPEMJ/OA7Ey6+cmSBHhRK?=
 =?us-ascii?Q?ZcjBDUyituTsa/zye3hyKoGgDhsLoCwTLi3t07wovcatBg9aYPsDCFRM8tNc?=
 =?us-ascii?Q?cs/ouz9LsTWrSJWRSm8w3DrFQUPKcNJLmciiI+Hrqxdj3K0KZQqbslJsvYeR?=
 =?us-ascii?Q?euI7rtEr0U5LQPeXo4hwfW0+8tL3WwOsCYRidp7DH9+GAd+b0HK0qsQhLyW6?=
 =?us-ascii?Q?mKMOKfykUr0NkiGYCZiiw7BxrGqiafPZwZotWtAkaFHZFCqljjvO?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 089eb5e5-3659-40ee-e164-08df4e9ac3cd
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:31:12.8080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wQ5umhzpAXtRWqVHnp1bds+VeYLBRNHN/Cq9ZXEddkhal1mryk/gQ6BBhZZF3Wr7eJnlR+9PdpgNIkfwFikTe0ZdiBjCMCoj8C7VZZR4MbX/wu+DIynUNydxb4Il9AWq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB17932


Hi Srinivas

> The default ch_maps come from three file-scope static tables of twelve
> entries each, and links wider than twelve DAIs are rejected up front.
> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
> information soc-core can synthesize at bind time for any link width.
> 
> Replace the static tables with a devm allocation on card->dev sized
> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.

Hmm... do we need to alloc ch_maps for each links ?
Except N:M connections, the pattern is same.
We can share the same maps.

Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
just a temporary placement that I have thought enough size.
If you need to have more size, please update it.

Thank you for your help !!

Best regards
---
Kuninori Morimoto

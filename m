Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859926;
	b=VRWaBtwd/+S88qXj2tNo9CEi3UmyasGLBueKcmPrWKVl+McZ6iu1ppTQeBlgWGEOvAac
	 8vtAE8FkKBEqsMcjRjuHUN3CrXKbHihTcmfNWjVHKi9B1LUMOnt1K4nH5l9m92NZ0zmEv
	 6Xvn8ytSq11OwzjuQw0NkMGi+fR+4bi0KPRbCDzghIjR3LwTW9E+myrhBuagJe0kIjoBR
	 hpfn7gRkHXNz8v5iYPALm27G29fDF4c64v0rONbdONzcJXhAuahJiBmWEbwsjpKsnZyVJ
	 r5rzLl2vakkGsiiaXeckooIIn9TD5OEx4eGn1buf1F0kPCrKLGf8W6dfHyywRQoLesg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859926;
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
	bh=fgMPZxSXMJCoi1AdlE/HZN8cnz5C9tqIGcmqD2HfPmA=;
	b=Hm+o2HhSYohYTJ9B/K1z7p13bt5VYDrs6fbLQ5uosNpdMc089GgHafAq5KjvAAyK5Tlc
	 rz1IVIdILY61iUjj3GAK4sdir9ie2kyPNAeE99OoAZbl0FibiunHKm4GhO0Epg92oiX/L
	 0tkS1sslW2GEFDF1g03S6IFvRZH9Tefv7ps57QI6Y1ggTHd321RTOdS5XVozTrtNF4rS0
	 xZXs32G5kgB736ycu3WrbD2PDeHalxTt09UpXzYWr5ShxTIlsQE2g3MFY0rEDrdZ7L1/R
	 llp6tGCRXpUYoSWc5x6NPAaf3UW+WRsg6lPiTBP1Q7WhBf6wFcuxThoKA1JGbNOXKvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=igYMxt9v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011039.outbound.protection.outlook.com [40.107.74.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63F7606A31D;
	Wed,  9 Dec 2026 23:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=igYMxt9v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Myjz5LvZQf8SFCAAraCiZvz2tXW/mAOQ7Z1FBRGpQvmsuiq+dUxC84XDrViM0e4gvVOe2xdng99zZApffGG7SIJgefjjjQDGToplZvwT5Qkk1tlZRTWTUlmlfCs80RXDPuz8Pv2zmflNkhQI2HPdGgEMJjiDuzBfC6l2lM1OWIdmyOtQ/rUAHyNbAknvHQP8hNA5cfsr1OeLFpwNbxtyhOgkjlnlfr253sTvhP1jaklikpOCQzi6WeDMI00xfj7kCRgZQF3jgwfadL3VovxVNeOA0Jyphqv2KZBsXVNDGo7/wl1X7P4vgWT9qA2ijQu70B8GQ4YEgpdhbgxs6SniLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fgMPZxSXMJCoi1AdlE/HZN8cnz5C9tqIGcmqD2HfPmA=;
 b=zJuZ5QUd6vdubC+4ef29jja/QwTrAauDcANdSkVyJQqagvnHajA7wQ2rcqdjNtGrF/ER+SkSIeRotSHeZ3/uzmcradMudlt6zJI4DkVH0wIwORthY4Rj8+DcxpfGGncfnEnygL9VJKBk4mcsAUyCZvg8RTphyEyEw/EEucfRKAf8kCIA6zKbDg4SS96pmyrV1rY9CPW7kWagN7YekY75VHi7sVYFaOV+s44vXZUeZHeWEo+PpgDuadxFw0yYqKeXo1pyE0JYmxrD7Up+Mslxe7AB2ewv6V8mPvqh5Hh8stIReVpIShDSoDO+YY6PMOfLSWBzgCPPXc+VWUlQY8S4ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fgMPZxSXMJCoi1AdlE/HZN8cnz5C9tqIGcmqD2HfPmA=;
 b=igYMxt9vSbPF9/eqSQC2VtwSv+Aa+T/zRt089HFL4qSH+n6YzhfkG1aNVv6+4dZ6Y40SJWG0oSkamudu9XnQ68Mcd1qdCQYKda59yu7Q0rlessnfkD/ZHSmURQlcQiRzliAdAsO92jlOCmL2sJAzSsakTIJufU8WqR0dvcGQMtk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB9721.jpnprd01.prod.outlook.com
 (2603:1096:604:1e8::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:45:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 23:45:16 +0000
Message-ID: <874icm588l.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: broonie@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: Re: [PATCH] ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind
In-Reply-To: <20261209130548.1398705-1-rf@opensource.cirrus.com>
References: <20261209130548.1398705-1-rf@opensource.cirrus.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 9 Dec 2026 23:45:15 +0000
X-ClientProxiedBy: TYCP286CA0134.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS3PR01MB9721:EE_
X-MS-Office365-Filtering-Correlation-Id: c9d48e6c-dbc5-4eeb-363c-08df564e79b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	36ffO/LxF+sUfKX07/R766oHnxAm7eCwJUEUDwPeuX0jD9+rKTmAhXl3wTbMpYsN6mkMHsiGDP7yNLSYHZKQ/p9JxFqo+kbiojP9vY7ZWNddtpi38qfQlaPAhoWfydJxYn2/KFPD7mISJIKcnux0YSf4vmagdlNdqUE9qiq+X2Z7AkJgVuqgscqgiyS46EJQS9tt+uVVV0KneRJ8MMuozfa1nZkvVmC0qUcqXxmtyz8JNOFAWm0g33A2hdgKryPi6GfPT8qOY+AAeW9xDx/AuMD5MDau6Cd3gVNMiy5qyrtLC+UtcuZ0KLxptdxI31sABKVe+MIkvF6VrMJqkS/Lhm5fjYRE95bkSiMj1xw5Mct1E7hldojts7nVXhLzfr4dpN0RDe+WuezvRupMaSnbEpaGPpC0cHpvRdlGvrP8ftuMyF7sy/HVgU46HbjRsFZb8fXiqB6Y4/8Ow7varVE4pv4hutBuhzKkRjKK11MafFkhV4/E6B5u8cObeXhqKtzIT7Nmb43KGtLZ3h18yRqZYdp6nPGnGZmu/kMGeyDGIkhaQ3PA9uqpvW7UBRgVxGRVW5tkB+NfQJzmRhBxt9LCohe94MWFOl5BT/GQCbcTq+VbEUTQ6o/6IQ+aYtkpmWKp1/lpD9R0fsKyb/XxPiWNFhJSGEeUx3MEFNg4+N7JLaYe59OMNljCEwt+A2yg2SzCpr+FpnYkT8Wr0bDTChyHjYE4afK1lb9uRD9fZBMHeTk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RV+hs30qsH22SAL7OClzSSxyeQ6rnW4aL7WtCmCR5QtZTWAanvu4r8zWqeWi?=
 =?us-ascii?Q?EzkST/uQGSckZgDrhQMJVAol3Zu0cu3xfBQUy3/iHUAlkNin0cABZvEeFgBg?=
 =?us-ascii?Q?HHE+rz9WF0TrU454O0nNi2C7SWMDyyF+xJvxDX1qw5aR6drIgulEV14aNR1L?=
 =?us-ascii?Q?jnlMRAuuyxiUCp/iWVCZ3vXnYmc0u+hZw8rVXpTx9wVVgx1hlInd+8l9oZKF?=
 =?us-ascii?Q?WSt8BlH3sypZffIiTGNVZXN1cpmwLWseN2VgK9pF9I47slrtN63VTxtuNCJ/?=
 =?us-ascii?Q?OQkMowYuLxFsLWKcUZFqZYFfsisUjYO4G0qzoo4klik7z2tpvQ6Em7jUfUMa?=
 =?us-ascii?Q?9NdmcS4+IqbQMGkm9//SAnzO9BG8gW6VvUvdbhgJ3CoWVwwS08Gjgs949W2C?=
 =?us-ascii?Q?584smTTv9b51fx3DNgUnYLT33h/yWwU6850pPJaZLviqf+UU1NNkiS8tYRhS?=
 =?us-ascii?Q?bH83RUMdVcZfYncPjWYmJVymL6B0D80zGJ6ln3dGRCZ1YYL1FW0E/mc2m2mP?=
 =?us-ascii?Q?1J6TKbwPgTyOtLxKj3T7fxpruRECfnQ4X4sag/yU9kYW2R666x9y0MtqO27r?=
 =?us-ascii?Q?/jxi2sJhVX4vzyPe8ubWCZKVn1gNHyfFkS3wsYn699lvpFC8zzF/KbD3yBZm?=
 =?us-ascii?Q?0zaUm0zEfQrTLllizBDI/0Pp8hx/N7MhVtgzt0WW4Og0kQ8wZD8h4fuxaD8X?=
 =?us-ascii?Q?7mebXhAiYCVwPydui3LbdMBPEfY34vhx4hfQGJphAaJQBW+XtY+yx01f0Gml?=
 =?us-ascii?Q?WjgjAosqwz/jirfUn4yUjKDoHN/9gI3sgyJQR+5AZAXqI70xq4G31SHQVagp?=
 =?us-ascii?Q?ir2uNsmdNlKxHPXl43kvAtqngbINWsc4RjB+py5EcpF4BwzU/xzPK3bgStxw?=
 =?us-ascii?Q?O5tUabbzIEVNPZjd2UujdU4+/PYrQmyU07zkohe/Uijns+LpjSTm7b0GEvzw?=
 =?us-ascii?Q?qOr47VXpP71+a1JOidNopSrfq231rsTeR7Fn3E9nrVJU32BWJfmzAK2LNHVy?=
 =?us-ascii?Q?rTiXbIdl/F0qyrIJSmI2qNoxlD1pUM0N5L5Bo0bZTu9Xf6e/fOBgX/56g6q9?=
 =?us-ascii?Q?S5e5zlGhyH9VGTKTLjIgCV+lC1izTSt+TzWe5dbg9oQgUsb9Rv7KM69p/p5m?=
 =?us-ascii?Q?OJg5NBikalNGpBF5Lz7O3GHqfKyE2iQNb30tsRfTCwkN9jHEeS9SHNu/1m3z?=
 =?us-ascii?Q?bqpSV6X0YXskROEZYWvSmd0zPrkfQtnfGjp/od9mVAhlS7WMyILwIKqwgEtD?=
 =?us-ascii?Q?uTKU5YT2UWuhgaVMR6Mp+vkEbZ5kgwb8y2e92SwxoS4Cyc1rreySWOCZjEv1?=
 =?us-ascii?Q?ruFV19jGYForGrMHq1nee8PaxNBpDllrkgz9b4VeYQo0cW1ntXvErW13yjBg?=
 =?us-ascii?Q?LPKNORKHWxT7hYmJ9m+uN0LiObHmaGAFYjiM9dmIvuOG2rzEKtLhuiv4WEKB?=
 =?us-ascii?Q?VLf8nWdSVWjKFaHBkSQAlei94bUq2gvO7pClfhGIrSCcd1910TQIZsv5nxc2?=
 =?us-ascii?Q?cZTIRJCXTpZRctqktXES2kSqRcKGj3YBNJ6q6PLmFz5DyEckvDJqdn6DH2II?=
 =?us-ascii?Q?+sv5Mp8cIMHc7bOVIvThWSUvpzFKUITv82pmQ/Ub7LCYI6MvYODuqr5Dnn3o?=
 =?us-ascii?Q?3Ig1rrpoqeLRdCKtKBjIlfhefLoltyOhKM00rnPmwoaQh9Gn4ER+O5/ufdFJ?=
 =?us-ascii?Q?g8uGCZZJOf287DJhC+ZRkvS81DzOvXQibcC2KgcAEjTxGWkn2QuU4qCE6QRX?=
 =?us-ascii?Q?iIJACE9idifREkHHtd3uGq1MBXeLvP4=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9d48e6c-dbc5-4eeb-363c-08df564e79b5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:45:16.0707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7sD0qqEc7r/v/hzgT738NAR0FIsBO55gE1iYEz944YStCbNA7p4UOjEtlqq/Ob4uvhbo4x1FQzght7Grp7m2LBGTYS4k5B84iAjcfrAr5EtZHK1TQZTD3moedzaDwjnX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9721


Hi Richard

Thank you for the patch

> The params are part of the dai link, so they should have the lifetime of
> the dai link. The dai_link is allocated on the card device, so allocating
> the c2c params on the card device gives them the same lifetime.
(snip)
> -	c2c_params = devm_kzalloc_obj(rtd->dev, *c2c_params);
> +	c2c_params = devm_kzalloc_obj(simple_priv_to_dev(priv), *c2c_params);

Indeed. So it seems correct.
But, could you please add comment here that why it need to use priv dev
instead of rtd->dev (= lifetime). Code is correct, but is confusable "why".
Especially, same function is using dev_err(rtd->dev, ...)

Thank you for your help !!

Best regards
---
Kuninori Morimoto

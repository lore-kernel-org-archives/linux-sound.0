Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553273;
	b=QqVV3xEwEMIHX8aJy5NoqxpmK4FDeivXwP/0AmT7iwYAWrreoylChYWXzKKq0zP9cVts
	 oJaE31osP9euQ0/AVzBOvgM3JxKzMHoC4/sEe0hkA/1AMoQY3jGUSA4YIfJ3rx3chNtd1
	 eRW8wTtB7I1LFrGluvZfpYH7hak8oRJ9MaXBqNKl/HdDTl130PWRnyyO/kP5cybPsOLhf
	 7J3OcJIQ0FT9zg9uxlJy1YI75/WjIVS2RjldFq0Gt49o886LuQpLB0KY5UJsHz6EmXRvJ
	 ASQ1bHOGl7XfptjODzHYpXIzq6vPK86bqy4Nxw+inRHwxNuFjoxrUXl/GiIzKKO0qcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553273;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=/w45DaUijxEtEFcNHwMY47LaDZFt3AicB6/JVyFMGQI=;
	b=P+FLY4PgF7Orm80RYnY9ZJbK762b4Jdi0DtaIQ7LlIS3RpTA7hDcJ4NCZc4RQYCfztBS
	 pxsO9JBEyBbZPU+JGWOY4yugsWvZC0RyxBokraxoDwUAPD2mCnD2RKU73RhSYwf34pg7O
	 Wc3SsYvf3hzbXLhr8WuRWaK0tt50N8I+QBZnmHruXb/5+2UocrZUnn2yS9nSgNFBX8FQe
	 +lCNLxK0qduTcl8n9orSi8HGVrrAGjFsfEXAryqOuIyCoqotXt8kGOf+DvjjdLraXWbZn
	 OJJZFPDUXn0VJq2kfeIsQdkSzZu50hOkX9P6ydb+/2XU63FvVVQySnEexgbu7sOBnfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SPdzX+OY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E2F606A323;
	Fri, 18 Dec 2026 00:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E2F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SPdzX+OY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jDW9LhNpCGjY73lxTFv2Wt4cTe+guMQQ2sJ3M71+5b1Fckik8R6zO9gxbRGPLAP5vuxGZ7o2PLP3JfMkHApCHF5R8nRk94lU8dB5nJlcglo6G2eKbmmLz8GTi68pEkbgyril+WU+PnFK1F5fVVUJ8RUId7ORHJS70owaQ/pTs6A4bDDjLfhybeHeMhamkf3a03l+41UOmfsWnW3kn3fMX3uexNcu3QlAVIe3Ab39pz+s7iaJofO73/+f0co2F4jxcMFFpmSvjb7vl955OfcQktb26/d3kMhO76A+DdeHatRAjuG2Iy4YwNtAKw2HZ9ll7FVbK2bZ9jfGKDuB5NvYqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/w45DaUijxEtEFcNHwMY47LaDZFt3AicB6/JVyFMGQI=;
 b=tdHaftGNST5hNaZp+bwodnRguBUfkkYGLPBXl+ufs+yS+XT5MB8ilYyENyOrvdqgxuzF7vnTU5FGixqj5gZD2+g/ul7jG/fQRx03G13ad+HNfdla/Ggjj5cmOpSFV7FQFxf1N42clDJcNYJoVLYkAutmyhhseF2asGcGvqxnW2r462p1r5zEoxjCqGe298nOgkNutsyabQJ/FS6DVdm0UOVGioRQ9xWLgucXVnaE3bUvhJi6vymocLO3MOcGy/aOnmDE/700EFO2T3881WVxVUrBVIajKNGkK0G6rd9nxHLb0AefYwSvuVTFxMO1NPtREFTtjSWBj7c8B5ieV/up8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/w45DaUijxEtEFcNHwMY47LaDZFt3AicB6/JVyFMGQI=;
 b=SPdzX+OYqIz3EbGUQEPGU/aKn9lpMhX0hGW9B5Z/oqOsS9v1GPyySKbtk6w4M5wslBulE9ozHEtz/3RzqJ0CoFUw2DVQBFeiG6SmSbHeDVhugMr6bQVo6Em6Ip20oCMcJaEHRdPolWH3yTlF7+15dGs1x4LigNRRuID1wxL4xAg4K57y+qYxqQNr8F7g8TIE8XeyAbcNNAJ8shbZaq2zdnNBr5NGlCoQWOAhJ62t/BU+PLsPjlFi9hxi2l8Ziw63QHT6gO8d8Lb4DMHT8WxUhU4JNsSYzDj5QmgYncUVpH+kjnHrtXqOrPz9sXoQEI+BhYFk8FkLlAMan1OK0cE77g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by MN2PR12MB4318.namprd12.prod.outlook.com (2603:10b6:208:1d8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 00:21:09 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 00:21:09 +0000
From: David Cemin <dcemin@nvidia.com>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Trevor Wu <trevor.wu@mediatek.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Date: Thu, 17 Dec 2026 16:21:05 -0800
Message-ID: <20261218002105.1141753-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
References: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0135.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::20) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|MN2PR12MB4318:EE_
X-MS-Office365-Filtering-Correlation-Id: e400cfa3-1f70-4fcd-c918-08df5c9cd06c
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|5023799004|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 PHMhNoBC39bcKE0cGwIwuKmzhHsDtOYZ94BE6/lzfFO3s0mcGq3urMQbD8VC1nhjV2sEf9wJJsAWoBdfDF84iptV3TR4LbngzvlAyqBFCmc5fxGv5VO0BVWOmtNFBWaPWTbYhP4yB8arFAeqBDk6zhoMt2GhKGD88TkIWVzyGVE5GwFcmxE0eePq9UYD1XjyUi5DcszljqpEbTikhJxHzKsc+VHZcP1F2WmJjb1lRiqvBuE8pFysO0+rarsEcVQb/tTVvg4I0L7I60C2zEDEpCYbq+j7MvTDWZ24mvTbXXsSmNtPpN2N742yYiJQp0GdterdiSucmNx18EeUSgSyDQYOsOadtE9KrIGvpD0hdgLoEX3xZHacIVT+7MK6cSxMKX65dvAq7+MmVZtAcvK53uTGJ0XmsB4hEekuyGhk6QtuADLsvblk8mnm5N0vW6aX1MGuV00/Nff1YRQdigk+dqgFsx4XOsgEsJmD4jf0YUlWvUAhVr9rHSKWd8dz8mN4htQHfDrKu8a0twcGs9ZE5DLBON0/IuVlm9JvnEAbEu8czsdqh408lBtka9OV5A71bHvEFsozgEKAZf9PHunWTVLLjMyCK/jInYiK1yX85wykg5u6c6ojPibz5r1O79mFSs6cq/tuWUG5RytTsInrEM/XEqW19ZIwY09C9aa5snU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?UsDDGV1leeNaDDenwcDFv9OW8b77bX3nXDFvglbLfqBma6VI1J5p62ox8Ig2?=
 =?us-ascii?Q?RrJQVAu9YOEg9+P8JK82yt7S3X5xI5XChGgnD6aXWIPeCl2PcC3z1am3cgzn?=
 =?us-ascii?Q?C4kGdxfNhlzVe29mpJDj+b37fkzH7FAMaSac0ecaIrs93UnvWHztoO2MrD1M?=
 =?us-ascii?Q?wk9VL8q/I62/TXq+AjYgeYQp/r+iCvGi6Le9A4Oo8kOsexVV8abuwXTjsXcT?=
 =?us-ascii?Q?5rnpdabwJbLU6/+nUiPJbY4GGKqN4oHVS4+g/8q9nIxusRHx5J2UMmrBI4e/?=
 =?us-ascii?Q?XCE1sVVydB37xduqZ1LsBpoUrrWWhN0Kmk2HVSAxSIicfrNj96s55jgRxJVV?=
 =?us-ascii?Q?4Cx/zTIjd5k7sc2GU4qAyQN4sv2lS8p9Acd2HwIsbO2NaezW5q2H8xyuz5l/?=
 =?us-ascii?Q?gn1VG1oTbtdMXAWphQx+xU3UGvCGh8SSRabVclKszUz4vAlAkgxDmJEFU2MX?=
 =?us-ascii?Q?icjORYZpNwkD3aBVek7X2nr2JsqTs73sVgorIAcqI1Jv9VKZ5X/7zw7YX7vZ?=
 =?us-ascii?Q?XShMuq2426igi/xC7fWWbXYcVUidsSm7oUuLSZfIgmmuaXWNzGNaorcxRo0j?=
 =?us-ascii?Q?TwzqHkPhNe2ppCI5XIIoySuuBAxZuDdA5FgJj66QQ86D8em5Mh3ot73LhFvB?=
 =?us-ascii?Q?BWI5tZRvXpnoptRWBnaDX+ExtYJ2lrWz70WK5z3OV7YlWbLWHpz67VUWATu7?=
 =?us-ascii?Q?egyJap8PeeLwKowtkgMIGaIb2Aax9sOpB01nr80t76TKhGjJX8KotklobYCP?=
 =?us-ascii?Q?zz0J7unJp5++0Gte2BWVSaSBnzq0axpD3pex/eWa3s3JapkT+CbrLvlBevJ/?=
 =?us-ascii?Q?1FHzKUmuYZF08Hv2hIibeFP/4lQmJGWSUZyOhXuewSsRcSUucXOWebCxlypf?=
 =?us-ascii?Q?ZzOkgV8MmDj3KgnI7YNr2d+3bqz9154r93Bg3Vdfh/iJMu9s9f3qQcpEM5/i?=
 =?us-ascii?Q?fuBsQk5hhk1COroLaawjRW1vXKDjwOezSKeTXyOwOP2ItB/SCmwQ+pIBLqgP?=
 =?us-ascii?Q?c/C8ipQp48W2aj8JTRg0Uef0gDL3ohqV1z00F83nze7fdAppuW56Nq4Apbz2?=
 =?us-ascii?Q?uU3qpjGXwEKynGvdG/9tc4yBXN2v2QixynM9bWnYPJd9LNNEaAQL36cFs4kn?=
 =?us-ascii?Q?t1rBNLxqSxM1a+r9TwGqAfP+jSCjh7hjmHQj0PejnVx12mJSuV8/7DBeR0oG?=
 =?us-ascii?Q?nKofv9EB1bGKKa9yDhLrm2nh2+fOo9iMARnakN2OEitM15UR+YAq54X2TZjz?=
 =?us-ascii?Q?w9iOifssjMZpREHigD70HyF8JXCqzF69Gq9Yf9NontYyawO0Rh/UiTrDIJqK?=
 =?us-ascii?Q?B1TUfGfPlseI1WpLTrwZVx1YbQ2lN2p1G8QB+t7BoaRK1zhDuHy+SxzYz6NJ?=
 =?us-ascii?Q?jRAuUOD8YS3E6CRdxFRLOqeKMj9dwJ5pC8uCR2l++19Nx3VGGXS3V3clmrVh?=
 =?us-ascii?Q?A7ebkYlBuUpwNKwmi8iXVvehDzTq01hdlsj2AprDzhiRALpvPhdt02iJ+N1j?=
 =?us-ascii?Q?WBCedRm1YuTDIYz6FdyKdFn3Fad7rF0v9qcdiWwPO7fB0SVOuXpoIlW+kUPj?=
 =?us-ascii?Q?bYOlTMdlphVcFhT6w79Nzf+X1tBSUA/pmZf+ZY4psJlTiHaJCVNocrMofLOS?=
 =?us-ascii?Q?XDC+Yf44IvghOSJ11aNR6HoaufKSwi8kpOsrXdGFs+l4ticLwbj2gb2jf4O5?=
 =?us-ascii?Q?OMMt//bj88LcCOlH8kZ9lzsVj/51kYd7XEEBEQAYqAeopQqmc+25vBOOXUkq?=
 =?us-ascii?Q?+ZbhDg3KsQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e400cfa3-1f70-4fcd-c918-08df5c9cd06c
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:21:09.3883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dJDFx7nHjjpPVHT9AEhnQZDptwwQvekn+3WkZ7sefbxQ6WQxHzPA/2DZcDF5AuJwQDwj1z55QiXPGoOkNkowgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4318

Hi Akari,

Both links point to commits of mine in a downstream tree, written
against an earlier version of this driver, so let me answer for those
two. I repeated both tests today on a board with a CS42L43 and four
CS35L56 on one link. The kernel was a downstream one, since the board
needs platform code that is not upstream yet, but with the same PCM
formats, the same AFE routes and the same DAI pin allocation as the
applied series.

On Thu, Dec 17, 2026 at 12:39 AM Akari Tsuyukusa <akkun11.open@gmail.com> wrote:
> 2. What about S32_LE?
>
> NVIDIA reports that S32_LE causes severe distortion [2].
> Have you tested it on your hardware?

It still fails on this board. S16_LE and S24_LE play clean on the
speakers and on the jack. With S32_LE the left channel is distorted and
the right channel is very quiet, on both outputs.

The AFE is not the cause, and [2] is not the right fix. The SoundWire
DAIs of these codecs declare S16_LE and S24_LE only
(CS42L43_SDW_FORMATS, CS35L56_RX_FORMATS), while the front ends offer
S32_LE, and the machine driver does not limit the front end to what
the back end supports. That also explains why S32_LE was clean on
boards with RT1320 amplifiers, which do declare it.

With dpcm_merged_format set on the front end links, the PCMs on this
board offer S16_LE and S24_LE only and S32_LE is refused, on the
speakers and on the jack. I will send that as a patch on top of the
applied series.

> 3. What about jack playback routing?
>
> NVIDIA reports that the current DP allocation breaks jack playback on
> single-link systems [3].

This one needs no kernel change any more. [3] worked around an earlier
version where the jack stream had to end on DP5. With the pin
allocation of the applied series the jack is on DP2 on this board, and
it plays on both channels once user space selects the route, either
DL1 -> PDI5 -> DP2 or DL1 -> PDI2 -> DP2. A profile that always sends
PDI5 to DP5 fails to open the jack PCM here, so the fix belongs in the
UCM configuration. I will update the pending alsa-ucm-conf change.

Regards,
David

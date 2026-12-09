Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828662;
	b=B90+fB7crmi9M4o78io1ayaKKGAHQYammqXCBzaT9RmsIkZGMOERtmcfnnRm+DUzA7GQ
	 E3wT3viqyruy2blz9Uzp4uo5RI7RQR0q2rYDdVxoquJ3xWPl7Ah15SdNBiVxD0TUN2/+L
	 h+icmHKhXjktz7vaYkc3zOFaO48exClCN9Q4yRQSReAlXMfM8g2/NmHt+aflAjQvSoV90
	 IxuhGAq1TW4iwT88rt1WTdmt66upmi/lHW+1/XnfJM4HJaWEZmAe6uyaATaWWtqCxCMWT
	 3asRPALKV4M0wW27rAQjMsYbXItYtLNJTHANgXqv851rU6npmfQzVKOpiDU2jSKOexQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828662;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lXAxWZyy0auBO61c/IXPmwbLmmubudIhSB6BKPVgQN8=;
	b=itS33fUDO3T8i+EPgSs57ZV2nkm7sdBjLXrWLvOVle5XPARJCpFmkl1rnr4sogrTIqaf
	 bqoGczWmBsHEE6WQo20XXW/PPfNAgsE62QYuyI7Dbrgoui5apegwRsItjb9LndEmx2wC9
	 6KCZuLwZWwYk1o7j9IwEE8zwyQGu8tNc8u4Yg2v6k2LveCrWJSRMGZ80EH0CGLsNMWbZ+
	 vNhgN48tiLixFc6JYf5nvWXxVWXDtM2a39BHhNsvi1uhOzmuOvgj4wbIAEMEuY1/WFsNQ
	 yzixfHBVCb9+UEoTwj2A50MyclYlpP+twMNe74rFnVcdK6gS3ugeAG+PBU4bxK7mMYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=a3Y4WFB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.33
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011033.outbound.protection.outlook.com [52.103.12.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3EF606A31D;
	Wed,  9 Dec 2026 15:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=a3Y4WFB+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LRL5342aRAG1o/GePFr4NO0kb+ckWznHyRetG/z/TzDPYwMBkDT3IXHQAtqVdafMdRtXHEgoAxYqTmFXChLNjhghF7CegaPDZ3aiaBWKCXaEGCiEJcaDOWX10b1hhoU22ZM9bAY7zYE3IIP7y6tiABqA+d1utCB5yyM3fw/EI3VzgMkg9yQUQbFv8UwhRqlvqDXerEUlZ6ltnn/x6oylNnHvkW77n8ukMTvUN+gved3jMitgTR1fpjWBDq7BlrnhqyUwyLzqbXsZi6P0BUzpSyuYfMhfeaE9mVwgvRRpEYfhebBxRYRyK9mCz8cwsZPcJYncTEy+v74S7KOjEBZ/kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lXAxWZyy0auBO61c/IXPmwbLmmubudIhSB6BKPVgQN8=;
 b=Mn4Ir3ARh6zBmFidtzdzJ1HE5f5fcbhZi9SzqngdFfpELhCXzoGPzokOt7GOQb0rPLhaSyzFiU3UpCceiv8vdyHdv22iih9+bdzcND/NsfPdw4sNm/2PUx8rWbSOi8fNoHnthLS+KxY74OajjkaVVReMSxARlZ99A34ITj00vvNmEOuH+FIqK9Unc2D29aeDzGlbkUhPrZyLTnZtW8tYwXhXn8b1GbE2XZp54o5FwA2o0xjdlxTzj9QJKytKmrco/j8HrKXq+SSy4V0Yd/VE+L7NflZWFTfcR03ABc1XpmGcC2UdbaegYQIfKF0TWG31tihbSy4MPb70+dnYLLIrDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lXAxWZyy0auBO61c/IXPmwbLmmubudIhSB6BKPVgQN8=;
 b=a3Y4WFB+cnGad3uv0P/RenjNZEffSeT1yYiThShmX2nyLUnzwXYyhcWbanjb32M/eMPWWxRytRclhJZg4i0laMzTvnaR0Wo0mgLZWGNjxHWP2rMPKZ7aaTBYyhLBndHQg8F4KJ5DkUn+5kN7JTdOjEfF47KU7/0WofVxzGIH+Xq6t2WkoEg19zyrUkB3bg9cTN6u+h4abS99+sXaoXU0njpplkhELz4CO3IFTK0SXarEjy7L5fFLJozCqEDJHaN5rrEjb5A20CmW2Kj2QnMC67oZcGIROzUGcCGLzPOXVbNQhTFD/FDxKc56OCs+Zpm2fp7Qhk186DjVwGOvkXT9rA==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by PH8PR19MB6975.namprd19.prod.outlook.com (2603:10b6:510:229::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:04:18 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:04:15 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: xiaqinghuan@mail.ustc.edu.cn
Cc: alsa-devel@alsa-project.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	robh@kernel.org,
	tiwai@suse.com,
	wangweidong.a@awinic.com,
	marco_giunta@outlook.it
Subject: Re: [PATCH v3 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
Date: Wed,  9 Dec 2026 16:04:05 +0100
Message-ID:
 <SN6PR19MB2303D97C08A4E455D5312E8FFC552@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::10) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261209150405.32155-1-marco_giunta@outlook.it>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|PH8PR19MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: a57a424f-4b07-4a04-c5ac-08df5605b0e0
X-MS-Exchange-SLBlob-MailProps:
	qdrM8TqeFBvhuFgLLe5qs4jWk9CHdv0AezbzeesBhiH7zAIgcqN+tI32NgwwpPIbbFj87DQGmC8LWBRhMzNuoP8U/L956jsRPLu6RHfsb/jJv5yCNzRw4WsUpsSwEuwCwVGmhZkigtbs0EX4V77rol9047mA2FAraElY665BAUiGR2VQZRZpc9JcWK6hfJMPKFJdgjuUS+P4f19GTp/iIvEE7NX0DuRfQU85xPrr/kkhj7INMB/SXZT4bT48nUq6dXEAqFofkBzydP7TNOodh+0JS/rBfB0+nfdJFBa94HIBpG502s4cJes54V4npiGszrKasgLZy7ChiYjlZ4Wvn6MONG37m81tW2J8t/P6VTG/7vh26MuAbsr0uY66NK6pSWHrShsDWOFoESFJ7rga1jlx6VhEcK4vWQCInn6ClH5ks0EaHE7VZ5wtf9IxGXZj9AIuowa7XfD1T2rpftw1pE2nNIqIW5gtRhqmfKsBODB6LcqxaKpFCF935Lx3BkfoVLXCTi0FnpYLMVipBeOU3/bhyiCcRqj5luzd6w9ocF36dCqz41H6sQnW3P8t6CViKd1gmJFmH0X6P6GLoCHR7Ps0WL9gJepQEJMO2u6EsWHwQrjcvQTtvdvKpD8Ema8eDxzZSXY4XDKn3locXvqo0CpmbwS0ZHnCipzgsF0JrRjrFN9bVPFrHaht2ZwSXtXPFhWYZwH8i2HO/xoxcHjxA9WobzaIJU/YcjH+0RZ7LN8FbS4NhMLooeW1jEcNyFFckve6W0QLXqPGBh8ZvVdyqDS1doOJOi6o
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|5072599009|23021999003|15080799012|24021099003|55001999006|8060799015|19110799012|25010399006|260925184616899003|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?XCOw1r+hzZIHVY1r0QVMCHiV25SM5sqkKSpvi2+paVvq/qwIIteoZSM82SoL?=
 =?us-ascii?Q?sbbjk0jFSAVADeIt96UZjzHMf8fA/oJckJ2Q9Fe7VoWIMSFDbi7DLO6ClAG1?=
 =?us-ascii?Q?ZaSW97EYHuwOjl9CICE4+JlWL2w65gu8PSp6jmZ+ndczQL0QVld5iwdjUgZZ?=
 =?us-ascii?Q?QIIDdm7vZzc8nZ2Jr1qoLZH+dAdF0e8RfC0gPiDQtLJa8GC/GWQCnVzL+vo2?=
 =?us-ascii?Q?Hj+Mk6Umd7+9JqgQ7YDlxlDn5bS0yEb1vQb8xA+KcqcBoVwsdaEUe/OmVj3o?=
 =?us-ascii?Q?rXIXTwmwN2AcX5iC7BRfLqoO1txGEZlxcqcMuJkXXrr6F5Ey1Nt26PuE+aQY?=
 =?us-ascii?Q?62Ww8KQUXZzrpguK/GNopwrJqmBNDvkvchU+4jxyw+ge5Qc7xEjUPaAsWARU?=
 =?us-ascii?Q?f/cTBhUuLUnQIfcpRGRmZf7Ar750sn+bRl4hzPGfuO3DTz1FVCW2I1NwLFyv?=
 =?us-ascii?Q?VFuGAfyubN8jqV3VObmEepISIV3eW9atpHToHiS0HCCT50m+SORbH8WDFQXW?=
 =?us-ascii?Q?UF6R2x6XMHYaub86KG2WYghjRP3KgO5EwNVnRF7X9/cBXREA6p0TS67ekPQr?=
 =?us-ascii?Q?1YdCydp3pNNZJjUjrQIRXCUw/PW8ZMF9bc+fPl4n1mXhPUYxVfbaJZWhFFjA?=
 =?us-ascii?Q?CciqIuFBbeYbGoRjGVjfstMGIaNZy+ZtabIanGvvxAblDZcMMBQaLpgxKOrS?=
 =?us-ascii?Q?OAmYmA+OpDi75JGK02md//hdbxUZg/cKOLsYHqGE5oMksAv8c479YHj6Vy/T?=
 =?us-ascii?Q?2YbnOM93zyMes2rnDyJ/y5B2spseMyR9Fqyg1sVh2MJHTU3lbGNNsXb6jfCD?=
 =?us-ascii?Q?1AI2OsmrjETJ+tp++2UgngEOveGdAHps9Vyxi/4jHCNwKYKZLA4ywmMXznxz?=
 =?us-ascii?Q?13un3ARNThfnw+QD5GCPMQUJJH1fHO8wzdDDL8Mxj3+IgKwnal0DhiUeV81P?=
 =?us-ascii?Q?AxcxCctZ04PZQvnD+5V/Xdv+jt7AKeAGIFjyof/zRVPOxBjDJVA6YLeE/k/Z?=
 =?us-ascii?Q?8VcR?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9dBLJ1R4+cHbWmeleu2ImAmIUpINBWkAN5hIHVZObOEhrQa59O5ayCQRYyaT?=
 =?us-ascii?Q?HR2cbeASyt+NAIHGKA96EwgpE6UaAoAMrGpshBKds3XTBqd0/kqf5tsDjKz8?=
 =?us-ascii?Q?sO/TvZw/HwLwKSvSxtYkb+HVOmHC4I+UnjHNIFcTfXVqwxaRftDE9CAHVg7W?=
 =?us-ascii?Q?tVU5c+jsDQ8v1NmpsmuCmXeC+L0XB1MgeBmS3O/F+wMAIa+mfruy7n8PTT5V?=
 =?us-ascii?Q?O7+IOuyUm4SLvSfLSqHfPtZ/R7Nu1cya2guzqvhage1hYYSK7yg+vS8KDtXk?=
 =?us-ascii?Q?3GFItZcnBQ6/Y5hSwzNFRZ8Jwzzzx2ZKwJwd/Lmw1nYXJEDJaig/msNDiJVO?=
 =?us-ascii?Q?V6mXqw9K8Trp/UlakAjiIZr6h00n97GmnG8DUe7IAaJHjaWlcah6pNgRVojU?=
 =?us-ascii?Q?9Bjnt48RwKVqYlvSDzJb0NcXgYHYub6TRPFfJV0Q24g+3JsCEogOdCKR67OK?=
 =?us-ascii?Q?76ENDJ6+groXw5Fxsz7S4AngqS0nMJDzO91MLiIdeCuF+e3QmGWHzMgIMfoD?=
 =?us-ascii?Q?s7xrCOgKJX3Oxwjq0/DIsKZCBTA3zlQVqBC5shTk9QyZkY6H1qn80uCIf3KN?=
 =?us-ascii?Q?7dOjwi692I5r0wFl/PIFWnAOlFJfjAFypRufBrsNuyIZu0FItFiiPQ8y4CCw?=
 =?us-ascii?Q?zxlLT3G9858LtTojIFGT3Y57oKfemEqJqs4+QXotC3HfayAxIZNLAbBqQ/pu?=
 =?us-ascii?Q?vz38cD1BinmJuNu0aU4/KkdFDbnrQJYok4TbzNvgLUR3BXnwm4ibH4webMfY?=
 =?us-ascii?Q?nd2kAUsS5np3GYqFOpuZktOIwwe66LvcBoAVGoIq0OyLT9GicK6SRr3+/02+?=
 =?us-ascii?Q?xnTYqL3JlB2CU3YjaK5HaDpI24W8ouOf6cghlKc+8ddyv1w4/BrwHdzEXXPE?=
 =?us-ascii?Q?L9H/vK29/USEN54o9nTm3L5tbHzPuo9Dz6a8jD2gvoh6Eic2Ow9+eArywTdC?=
 =?us-ascii?Q?Xqeo+ZBw8PreYilohC5h57QcBDWsegnp0w0BWa8fYoEV64n4aVSovm36L+VZ?=
 =?us-ascii?Q?kfRX7QNMt0xORFnF7SFjH2V0K6W0N5OR+b+8lkx4EOhOBm1JOGWq8ENyBTOL?=
 =?us-ascii?Q?+7Qh7/9f3kRzsSazFb9vye/qq7yMdPQQC2Bc0nOn7SbERLQy9sgWTKeZjlfJ?=
 =?us-ascii?Q?sZEqSUrvdyqhepqSOKGXqZMiHR2gXMZQF6aLlI7f0Wj8jbhkwgvMC+2JzRtH?=
 =?us-ascii?Q?GkUQXKfqTLg3mwEHlyOJ1cRx8BlGreHF3QYpjCZtrw14QupsDXATuLKXadXv?=
 =?us-ascii?Q?kU1QbHajwPI4ZaqAF5cTdJ5ByRo58vGuohn7oiwtoe2s7awT2+8ReTRR0iSi?=
 =?us-ascii?Q?PV3maMxUtDKkU+80DK5wUGbTEqRun701IiDuiSRLjWFB4naffYb1J1m1m6VA?=
 =?us-ascii?Q?6MRrFsRaT1ZC5KiQacn2U2tNuEiG?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: a57a424f-4b07-4a04-c5ac-08df5605b0e0
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:04:15.4420
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR19MB6975

> The AW88461 belongs to the same Awinic amplifier family as the AW88395 but
> is always wired to a reset GPIO and always needs an ACF firmware image, so
> those two properties are made mandatory for this compatible only.  The part
> has no phase-sync input, so awinic,sync-flag is rejected for it.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates quoted in the cover letter; the design decisions and
> any errors are the author's.
> 
>  .../devicetree/bindings/sound/awinic,aw88395.yaml     | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
> index b9abb10942ba..20a74e9d1b76 100644
> --- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
> +++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
> @@ -23,6 +23,7 @@ properties:
>        - awinic,aw88261
>        - awinic,aw88395
>        - awinic,aw88399
> +      - awinic,aw88461

I'm not convinced much more than this line was needed in this patch
(see below).

>  
>    reg:
>      maxItems: 1
> @@ -60,6 +61,16 @@ required:
>  
>  allOf:
>    - $ref: dai-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: awinic,aw88461
> +    then:
> +      required:
> +        - reset-gpios

RSTN can be tied high on a board, so I'd keep it optional, as for the
other compatibles that have a reset pin.

> +        - firmware-name

aw88261 falls back to a default file name in the driver when the property
is missing; I don't see why it should be required here.
Indeed I would suggest dropping the firmware-name property from required:
and instead adding logic to parse (non)default firmware names as done in
commit 171b3663f33e or fc49516fbffd + 3e3a0bdf6a64.

> +      properties:
> +        awinic,sync-flag: false

awinic,sync-flag: false describes what the driver implements rather than
the hardware; the binding shouldn't restrict it for that reason.

>    - if:
>        properties:
>          compatible:

The existing else branch forbids dvdd-supply for anything other than
aw88261, which needs updating for the AW88461 I think.

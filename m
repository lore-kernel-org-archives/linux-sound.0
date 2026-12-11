Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988722;
	b=y9V/Zf4RsUrZbQDnIxdx8jt7JRgoTr4F5CS5ldjqEG7T0H+v+FDDcPPL2QmE2UcZ9DuP
	 y4AQ6UlpuC8FgLMUNtHH/h5B4osxi6RdssNUOG0LqQsgEMt2E4ps19NBVnUomtl3GYJM8
	 GJAotoqwu5aYOLxmJETLSrUmEYJNIL1lTTDmuHFLq74Z1gxThMAjFC4UXCmJQCGEvfUQ6
	 QHopRhOtFfy+3tpuwbY+HJ3oRGH9P/Oys09IA+bgNat9htrrhPmNyWVwW3vkBsgUy4J0P
	 bh8laMjB/VZGmdYYTE7tThCGxU1qDxUEeBxzEIyyhbDkXdcOpjRh0y+KOPfjI/UfQQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=I3brvFF89K+XqTQfnAjmBhxBNvA18dx3lK2qAwA3OWo=;
	b=gEUz0b+nMBaTMRNZytff9w7gbd0/kMdRYzFP/ii7FwTMtfBotiOvWpD2SOxOgOGb65Uc
	 JEzowmopb+IElhfHo8H9mkCEuNzjBVRGGVFMt/SFI70cxNEPRXfu9hDD2KA75sC3JW9RD
	 9OJM+LNQBRaNlzAAsk7wuaS87jLFcbPbmdSQreTsBY7Vgg1eWLE091CRirtpie54tfs/i
	 t6MSxcBtGTJgSqguyZDucKQdvnBn/uW8qte1lVMdJ3LlJ868LyVpfk2fUA2zdg/G0KzFZ
	 3NXChcKFytiXJThi5yOu1DERuN0o4zEbALbIEDSiD6kYV04GsjzeSBD/JuTsrT0L6+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=D7gs7vI7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.49
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012049.outbound.protection.outlook.com [52.103.2.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6631A606A31A;
	Fri, 11 Dec 2026 11:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6631A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=D7gs7vI7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QaaKoUY91J22oKhzZhYBSQUPHh3fmPeSnsdpTPVtq7UE3J4SzvhSlaZLZ34vv30NWIxAdRP65ivoYaDIMkbCsKzLD+l98de+N82OxnLxh/CoBKXPCR1CE+cuOv00RSphWx3DxBwnWQuEfdpyGZ7hSeRI6SaMdmZ0V3r63uyNerbYLfZ5tumYJgJpeTNXh6kJuS3zUDYfNbSqyl9VAk1GdgIUBnkWvVtfNtZGavLaNCaT1ZJil7XtSmeAZQnuqG7wDJMG2cQmog+Og2QcvX+nryReIoEiPo3HYkJg+v51drKbXPjreurXDi0TD7+g1x8ueZdqu8IADJm2tRcxVNxVFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I3brvFF89K+XqTQfnAjmBhxBNvA18dx3lK2qAwA3OWo=;
 b=q71thxtyKLL4zSx5L0YRwMv/QBqT9lGmAoIyqImfxEkIZ9SPDaewzhOewXhyRUMIc01g/ptcEMBjJ/8A7JYlJ/IDpc4SZd9v21SUj9pzbUp+85yF2wSzapPUywtdTJca2k0xyx1lh7xnUWLK3wNFiEw2ZXPBeLD2QXbp7vLxCakpN+rBujqIXOXLmINhXaZCiXRIQmqK/x2XNw6CQ12DZAcZIhYDiaWD+Xa++uZPxOordgMjqmftj/xD+W2vpOlMZRHiakPTUDqknB3tuA3yYW6jjVMLuDSCeQ8IYR/FJuADVPvH49UK0gL9fDjNEgTqAMuj1cm9h3pg3fzZL62YVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I3brvFF89K+XqTQfnAjmBhxBNvA18dx3lK2qAwA3OWo=;
 b=D7gs7vI7aRSYE04CVua+C99suPRns+UTYo7FlhEIcUAMz9/IkUNKBE6ktZbJn+WzvHYi0Gb+S4GZwCw9bncTX5jD14OQNXA5Q1ND7Pcnymno26JLdrLsfkfvXliS9TKoJx0gkevL4FvsEWrGZ14vGPWSkKEhfBkW7v6C8By19kvZkZmTLZSS5Fmi/I0lYuaU2pjQ4g6Ksb8xgcoBWLSPwIYBef+Xs0yXG2UB4XRKFWd9pm4TA6YmCkBCykCxJ8UK/zhHOedE3gZTkVKV9S/phpFC1mAKIZQyihy+iejfy+ywn6CPHH4OkOyvtpYhTXLV7ZhvHYY+t35I6GPDDdav2Q==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by IA6PR19MB724120.namprd19.prod.outlook.com (2603:10b6:208:5e4::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 11:32:00 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:32:00 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: xiaqinghuan@mail.ustc.edu.cn
Cc: broonie@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	robh@kernel.org,
	tiwai@suse.com,
	marco_giunta@outlook.it
Subject: Re: [PATCH 0/10] ASoC: aw88461: fixes and cleanups on top of the applied series
Date: Fri, 11 Dec 2026 12:31:49 +0100
Message-ID:
 <SN6PR19MB23032A37439C9DC2310C9F00FC532@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR0P278CA0147.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:41::21) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261211113149.25828-1-marco_giunta@outlook.it>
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
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|IA6PR19MB724120:EE_
X-MS-Office365-Filtering-Correlation-Id: 8883d0fa-1de5-4852-369a-08df577a5e93
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|55001999006|51005399006|25010399006|41001999006|8060799015|10092599007|12121999013|19110799012|5072599009|15080799012|23021999003|260925184616899003|1602099012|40105399003|10035399007|4302099013|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?AggsdvfmuDBr4QK1ZMS62in20XACtQjr15T1QiUzaKNRdiRQw3drtd1FIh7E?=
 =?us-ascii?Q?o4HOefa3CxIOj6kEO4uls0+TMoMRbJGOIQmxNEii77lZ23UPL3UbXyXJw7kE?=
 =?us-ascii?Q?3L+LprYvZM0unGd8mCli48ayw6NFUcMxjENfpN3dA87kGig7C+AaSgS4hdZl?=
 =?us-ascii?Q?8/FTjIPfTNq+Xc/nUYX0+Tw/opp15cS8kigUP6fblfO6UiKO38WO8FxJ6wyL?=
 =?us-ascii?Q?/b1XzNTwoqsf/j2OOCbwF/653kNAxol2GcwJmclgUznmFiNQEKnzi+B29fxU?=
 =?us-ascii?Q?VzGRf/0FEsBqG4yDWN+WrynxbZyMu5o5TVVC3HmNtWBFHgqEXmyRcgzIXLMz?=
 =?us-ascii?Q?8Eq7TeM2zG36ttwy2y77XLyXhLg8s3+kuD2tyvWWZt0gcemMo5U5/PgDOfMt?=
 =?us-ascii?Q?LQl18x5lakTHxG3XVeIPfurxenxc6Ha+RI8EKfzPjXMjg4GyjOj7DSiDZEVW?=
 =?us-ascii?Q?arJZiDlDzm8EDNA+r5ER6tcbGb/CVwJj6DXskcK9Lq+BlFghptM86QckuAI0?=
 =?us-ascii?Q?5dAqOJMyb97KGqEF/H2iTxqKXDxyeAkqCN+vdYX96vjSY8EcK8RDqAI5HFHd?=
 =?us-ascii?Q?m8ei3pON3z+lYmsphJo8+U4DfNML1VOaMH9SINifNeMZK3Obg8FjekmmQdnt?=
 =?us-ascii?Q?qE2R8Grw6uOR4rsacCOp8KlDQjn0FVU0bv7f/seAnuoruZxQz/QUCPMm9ZAI?=
 =?us-ascii?Q?XZYCmxSAGqifBZ99TQyOVHNX4iN9k1Yy7khWNmKJKomeMawmdpWhbt6E9MzT?=
 =?us-ascii?Q?nAKF9b4abVA2TCS8cBJDoAB4VQFwEhNBLQGckl0CyCexQeTOVcfm3bWXBNiv?=
 =?us-ascii?Q?mmTqgTaHFgACQGcw79berhiUV0d6E4QpUNToMSFsR5ObF+33Zqbr/17Jfkgr?=
 =?us-ascii?Q?39ufGgWZqGPbcG52HDCGycuAySMuXJL0mrqVFN8CzfRTJwYztCS48S6mCbw8?=
 =?us-ascii?Q?dqAG10lngj02aVepOujpzlRZsPUgVPH8IwJNsWxUy+PNKyWVrHe2xT3RDsoH?=
 =?us-ascii?Q?a6imIE4jErLY12NmN7Zci28kTlFRyW/XaH8+NWTVVnHVD2/M02DmOUwNvQO2?=
 =?us-ascii?Q?mM/gLCS7OoojkkFaS1xy7M+G4pvsIf6cJcqee+lghm27KO4Y7XjQ5yl1PUqy?=
 =?us-ascii?Q?tD+qPWlVRH3z?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hR9Zrg1/WrZ8WTydiDpSc4QOC7+WrQRpBQ4qE3SNiHHJhDI0GL1S+/BLuaFo?=
 =?us-ascii?Q?idl7hflg3w6EHxGAaGHOulYFRf7Mfd6oP1JcYFo/4hdC6sF4HMra2Mt4TszV?=
 =?us-ascii?Q?/Au6j2WGq04LLdaVJTJuNorxp9oWZHPSOu5onkUjRhDCTzFc4xKZf8rbMo4h?=
 =?us-ascii?Q?N3Rwx8rYUAZ7N6Dtxjbw0pp9I/+XB0xegEMXD/S6z7vQuPoFj1YveXLDuvZF?=
 =?us-ascii?Q?BxVpEQs0u1+aXwKGdDabA5i5QBh98A8ZwZqpkjr4iSxAzqCfCgflRfXdG4BJ?=
 =?us-ascii?Q?iRy+aAW+MNRb7Dr4pqvsZ3a+YuJ1idI0qn/gQuHi7fD9PX6uR1pTLhp9grvC?=
 =?us-ascii?Q?5qxK897zq8+oD95CM04JTg/Xh3HlTLKV01lrvSvB9CUMT+SrlreW/KpUEeGG?=
 =?us-ascii?Q?MUbpOGKPqy55QD2BVqfC9jAp4Fn4juZItHEIz/JGm1BDnQUp/MlTpQK+bdPp?=
 =?us-ascii?Q?A9BcA/HDD8Fobys46Xz0pZZDsf7Je25y6vY95sR5oZeTPh53PI3fC5IVXbI4?=
 =?us-ascii?Q?EmSDHoV6VnF2yjcJPIF+be2dgmNIowfnDLXTYky0paFoo65bMXhb/3bSvsQv?=
 =?us-ascii?Q?GcnSCoxRxoyI6By8OYEniOrfZY2WpYfMSH225O+Z4bjr+MDW1z0FkfIvLyJW?=
 =?us-ascii?Q?GTq3wOzefLXYROgVjDYDjQ61pjKEzxB4xQDfFO6tgd49omHMTJUrcgKqnYQY?=
 =?us-ascii?Q?FUousrrqFLGuFGbhVVbxRdsbKcIR7VmmH0rj+QDq324nLJlQXNLuDxc64Lo9?=
 =?us-ascii?Q?gMv4RXBDTqpFoQKvZsOtRo8+0Gxxcsd/jXn1Bhp1wvtuxisE6YF6RWCm9buG?=
 =?us-ascii?Q?evQeao4lkpJ/TV6T10NYzfvyV2HiQD68PtWqhu+eqRuYSC9eKzZSQDK3juo8?=
 =?us-ascii?Q?dHWz2G9qB9f/TWvXBipP3414g4YlGwIi1n6fpG1jho1WhagLqMgmAU46DFnr?=
 =?us-ascii?Q?93dwCNoZ5L040ZZdVEVRXMxB2i5aSL+RrpfcUbi1KiSSwjmeQy13SYDxqr16?=
 =?us-ascii?Q?zoNcD6mRK318EgpkuYEhsQQisx8XEdb4NsuuJ11FgDIAajPZEQF/w1M4QhXL?=
 =?us-ascii?Q?aFyhTSo8yc9tTXmj72d8vG28z8JG+mdiX+4SxCF1fu8Ob0vePqkm6Q7pCGlw?=
 =?us-ascii?Q?ua0ffFoOi3FcGRgKDu+rWRZz4tyGLgYBkvFhNxtsEqwocWz1/GQotPw2kNTB?=
 =?us-ascii?Q?d/nZ/4cEEBSySgreZ5XDsbwVQ59MQ8l1eP7nB0f59Y6B1MC8/Pf94wfJMNwb?=
 =?us-ascii?Q?ayshiAlDObrfkxNEPKhGYV/CBu1F/Adddj+0O6ltH+bkvk1bnCnUZRCxkz3/?=
 =?us-ascii?Q?96EE1cAi61/ZjzvLN+m5F89rgy4/x0g/b0gGVwNBO9p2/oUhM6+J9aOcTc0y?=
 =?us-ascii?Q?iFqqAuPA7EljdKoIZBw5If006AT5?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8883d0fa-1de5-4852-369a-08df577a5e93
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:32:00.0698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR19MB724120

Hi Qianhui,

before going into some technical details, I have to raise some points about
the process.

* I am not CC'd on a series that exists because of my review, where my
  name is literally the first word of the cover letter. Seriously?
* Yesterday I asked you to use devm_regulator_get_enable(), because the
  _optional variant is wrong for this chip:
  https://lore.kernel.org/linux-sound/SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com/
  You presumably agreed to this change:
  https://lore.kernel.org/linux-sound/179695510556.1881577.3724102046040951580@mail.ustc.edu.cn/
  and promised you'd be more critical of AI output:
  https://lore.kernel.org/linux-sound/730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn/
  Then you still did this in patch 3:

> ret = devm_regulator_get_enable_optional(&client->dev, "dvdd");

  Since your patch 1 makes dvdd-supply optional in the binding, this
  returns -ENODEV when the property is absent and probe fails;
  devm_regulator_get_enable() would fall back to a dummy regulator
  instead and continue probe. Please don't paper over this with
  a -ENODEV check: DVDD must always be powered for this chip to work,
  so if DT doesn't describe the rail, the right assumption is that it's
  there and on, which is exactly what the non-optional variant does.
  The majority of Sashiko's "High" findings are about this very point,
  which you then promised to fix in a v2 of this series. What happened
  between agreeing and sending?
* Every patch says you "ran the gates quoted in the cover letter". The
  cover letter says "the gates quoted below" in the closing paragraph.
  Below where?
* The cover letter doesn't say whether the series was tested on hardware
  at all. The only times you mention hardware tests are to say you didn't
  do something. Please test your proposed patches, and report your
  findings.
* Several commit messages and comments are my *exact* sentences barely
  reworded, apparently without the reasoning behind them having been
  checked. Copy-pasting my sentences doesn't particularly inspire
  confidence you understood them.
* I asked you to slow down and give humans time to look into the code
  before resubmitting:
  https://lore.kernel.org/linux-sound/SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com/
  You apparently agreed:
  https://lore.kernel.org/linux-sound/179688833352.884616.17789967785359407865@mail.ustc.edu.cn/
  Technically, this series did come after a human review, but the point
  was to slow down in general: give reviewers (Mark included) time to
  weigh in, and give yourself time to understand the feedback, research
  the documentation I pointed to, and write *and test* proper fixes.
  Instead, you sent a 10-patch series less than 24 hours later, and it
  seems you just fed my emails to your AI agent and immediately sent
  everything.

Taken together, I honestly can't tell whether I'm discussing with a person
who reviews what gets sent, or is simply relaying review comments to a tool.
AI disclosure is fine, and so is AI usage in general; what matters is that
a real human verifies the LLM's output before it reaches the list, and
that doesn't seem to have happened here.

Let me give some examples.

* My review said that the real I2SEN bit "is never set". From the context,
  I think it's obvious I meant "never set by this driver". Assuming your
  original driver works on real hardware, the profile read from the
  firmware sets this bit at probe, and then the driver leaves it alone.
  Yet you simply copy-pasted the sentence and said "the I2S enable bit
  [...] was never set" in patch 2's commit message.
  Did you think this through critically to review this nuance?
* The patch then sets I2SEN only after the PLL lock and boost-ready
  polls, and clears it in stop() and down(). The datasheet says that
  SYSCTRL.I2SEN enables the whole I2S interface module, that the PLL
  reference is BCK or WCK (SYSCTRL.IPLL), i.e. the two I2S clocks, and
  that the power-up sequence configures I2S before PWDN=0 (it assumes the
  I2S clock is already active and stable by the time the PLL starts).
  With this patch, the first playback still works because I2SEN is
  still presumably set from the profile (see above). The first stop clears
  it, so from the second playback onward the PLL lock poll runs with the
  I2S module disabled. If the PLL reference goes through that module,
  the poll times out, down() is called, and since that's not a fault,
  recover() never runs to restore the bit: every playback after the first
  one would be silent until the module is reloaded. Sashiko pointed out
  this problem as well.
  The datasheet doesn't say explicitly whether that is the case, so
  please test it: play twice in a row, and read SYSST during the second
  start to see whether NOCLKS is set.
  Whether or not this is the case, if you don't leave I2SEN to the profile
  as you accidentally did originally, this bit should be set before PWDN=0
  and cleared only after PWDN=1, matching the power-up sequence documented
  in the datasheet.
  Alternatively, do as the other Awinic drivers do: they never touch
  the I2S module enable bit (only I2STXEN), so it is left to the profile.
  I think this is the better option: it's what the applied driver already
  does on your hardware, it keeps the driver consistent with the others,
  and simplifies the code. I can't really think of a real benefit in
  turning the I2S module on and off either way.
* For the things that are actual bugfixes, you didn't include the Fixes:
  tag. Why?
* You left in the typical LLM overcompensation comments, such as:

> # The AW88461 has a DVDD pin as well, so do not forbid the supply for it.
> /* SYSCTRL, not an I2SCTRL1 bit */
> /* Delays and poll intervals, as in the vendor driver. */

  These are redundant with the commit messages, and not particularly
  informative on their own.

> +/*
> + * SYSCTRL2.VOL is a linear attenuation in 1023 steps of 0.0940625 dB, i.e.
> + * 96.23 dB in total, unlike the 6 dB + 0.125 dB split of the AW88261.
> + */

  Comments aren't supposed to describe what the code is clearly doing (but
  rather why something not obvious is being done), and again you copy
  pasted a sentence of mine that made sense within the review context but
  isn't particularly relevant here. Just let the named macros and the TLV
  macros describe themselves.
* For things like these:

> +#define AW88461_POLL_US			2000
> +#define AW88461_PLL_LOCK_TIMEOUT_US	20000
> +#define AW88461_READY_TIMEOUT_US	20000
> +#define AW88461_RESET_DELAY_US		1000
> +#define AW88461_RESET_SETTLE_US		2000
> +#define AW88461_PWDN_DELAY_US		2000
> +#define AW88461_MUTE_DELAY_US		5000
> +#define AW88461_TXEN_DELAY_US		1000
> +#define AW88461_FADE_STEP		64
> +#define AW88461_FADE_IN_STEP_US		100
> +#define AW88461_FADE_OUT_STEP_US	500

  I don't think having duplicated macros, one for each delay, particularly
  improves readability. You could just do as the other Awinic drivers:

  enum {
      AW88261_500_US = 500,
      AW88261_1000_US = 1000,
      AW88261_2000_US = 2000,
  };

  which in your case would remove the duplication of identical macros,
  and avoid abusing a certain macro where it doesn't belong, as Sashiko
  pointed out in its reply to patch 6. Or alternatively, you could simply
  add yet another macro for AMPPD.
* You lumped together things that would benefit from separate patches.
  For example, split patch 3 when you redo it: optional RSTN, the default
  firmware name and the DVDD supply are three separate changes.
  More generally, rather than sending a bunch of unrelated fixes in one
  go, consider splitting this up over time: first a series with the
  fixes, then another with the code clean-ups after the first has been
  merged.

Overall I'm not particularly convinced my concerns have actually been
addressed. As I said yesterday, I won't spend more time reviewing this
work unless the next version clearly shows that a human has properly
checked it.

Best regards,
Marco

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105080;
	b=kvBVhTLAudO9XEECcpl27zRDflR+Xo8fZ3+lwwMQGf/M18ZhbGtr3zxiji7PZDOFN/fZ
	 Vvj8wzrb3tvlAyg34lpGdZ+77pJkwHA7YTsYRJ+oWPweFDiyZ1PXAKexmEeHBgSo/Xk4a
	 Qf+rU85hdjdJ2w4vR1zXApwRHsZ0HPVCXblp/FjjXKrrPEm9cYyjkCQyPh3LaLouZYqDw
	 AfhRbOxbMsufgUfDU96awmFEPjjKSMQLODU1tRHygEl2ZMOoF7ReE7fSDC6NEc0zUSo9g
	 t39RUgf/GqibRiEBR4IRS8bHYRmZ2755JU+o91htNojXzsgL6OD/sKfp3au4zpogicA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105080;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NgW+RMs3DYNJlaJ6HSgwLQx3TPnI+ZjoFFN7gRsAYUU=;
	b=lADmOPMuT7t/eY/QXmg27+YItv29kzGaaE0oHgmCBQOFbws3v5hMSZsIfXif5RHeRFK8
	 aNYOP8vv9mGakZQ6BXHj/8JnMohmKng2v1gYBof6VYkLeh5qWn5Jm2TghO5kOank8HqVr
	 56gIccIYJOy6Gli1td+qDXmr22N3RJI3M4/nan0h2K59d0r2Cm6zBH0M5aecDwoPLuvlT
	 HUm2dR6dMk7aabt8QYjZSXw9IsqoBz+Qlw1cEiOB6EDJivkTPdqk8qeSyNvdXn+ggNsuZ
	 6nqW7jCgy6wPRScsquG424kdVJ3ON9EihAIJAixTDMfgA0CqPvSxwJpeoJgao+A4aNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fzd7qVYW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.53
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010053.outbound.protection.outlook.com [52.101.69.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F45606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 09:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fzd7qVYW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJCghvBpm6dcbzjLlzk+SbWvfoo2Of48rPEkNOXU0E9H26n/4sQULBsclpn8lEnQujLTxo8eBbSFFCLpUSCxeB8b0YI1h2JoD8cdhIMe8Ag8IGeWWHR3uZpCyb14DYSHoa+j6T+fNKxGOEyRX9T6u3u08kq71hTla0MmU9epMz9Wt+zWK+WuglViRLK74+HwR5xtD6UHAwN7TthLFvtdw8I+b9RZbmmCLQnL/owcRjQuLKRz3EvydIuuGCrgE2Mnw1eaCp5LEc4EiMVk6+whGtfRzd6P3/wTh+AadoGpe2m9tY3t5c+lVy3erd/mIKJxntIzu/MfM3S1ptgLApYaSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NgW+RMs3DYNJlaJ6HSgwLQx3TPnI+ZjoFFN7gRsAYUU=;
 b=BCeDCznKsRo129STbmMJhhz/SypxbfoK7M8CtHySyIFyhDPZIr0Id5pizMCtTOELvYOssjrAl7JtT0LdnPKgHRGiVEaba99imYQdOarbRVkyUZPigLc5uQqUYt/h2jOEkPjVroYUirgDYhwiOGIORKROuEXpvtlS1xFUEMLKRNYfGnqm2lVBSvdbjg3mdH3QqvwxfhYNnlbP5Y7k8hlFivZqnPsTJ6f2AX11XbbYsJTzm63VxCAu4rQZz8q5hQ0yOq1+217nXgxv21Lw7f/2kR5uEXJIT/EQu4piw9hy42RiEhpGvGO2xDt1peQVv+D3C/my5YArXYw/3zFshaXIxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NgW+RMs3DYNJlaJ6HSgwLQx3TPnI+ZjoFFN7gRsAYUU=;
 b=Fzd7qVYWfrAiwT9CfOxHy5DIGYp+lKQ8K0RjOWfBT439P0lgbR/I/zGldV56Zqfj4vado5PoLhDlemMnCtjfj+J+mh1irdelugiMGNKWtYLDPjBh56iFjqcWY+uSOnU78uf/2UvWKRo5Cepsp8SbdTx1Yayb9c2JzOIF+YGRF5+1U4avA3YNy7J8JDkAj9sFKx2YND43bjOqdix/t/4brGijAmsM+URO2QyH8XCLScUW6rpGo8fOKDNumVxWW3/4ZrwwJTcCxd/RSxLsA748DkPT9C/tmkOmSe2xgkLgjnWLxHHaKQ1ggL1dxzOBd7JNLe+itUMnt1ATm4OqkXnpTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by MI7PR04MB114164.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:37:56 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:37:56 +0000
From: shengjiu.wang@oss.nxp.com
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Junichi Wakasugi <wakasugi.jb@om.asahi-kasei.co.jp>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Mihai Serban <mihai.serban@nxp.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: ak4458: Wait for register access after PDN release
Date: Thu, 24 Dec 2026 17:39:32 +0800
Message-Id: <20261224093932.4189704-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0054.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::23)
 To PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|MI7PR04MB114164:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3a907c3-65a9-471f-b266-16f12dbd2951
request-id: 9f2ef1ac-74e2-4fea-f8f9-08df61a19727
X-MS-Office365-Filtering-Correlation-Id: 9f2ef1ac-74e2-4fea-f8f9-08df61a19727
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|19092799006|376014|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	vIYMYed+8PpsUXErp0ymcsoagejIyNafwtL2+9RTLjHLAvYAPaRzlZF70riEGDmjjOBx3r6uIo5knUjm8aL1vGv4SEVSKwu5vAVFRzRf94hko/t0tZPcpF4fTIxX/TfhQyD3ec2YxLz5g2dECViHgszTkX+CIowNPE67ZSVAic4h+a1jDWvk8lAn0KM0mZS6CHW5EskHp/kMf6RdwUKZXc3H7wFu5W2UITcwkXJ+DtvHGKfI3/yGgUooFvuEPzbJezws5q+3XQZp1ycyG8htibVpsBP0LbKSvCRV8h+O0kk467pgRN594AvHJBSyqtrLA/Ig9PLJTvoza6RXxShZR44RO61UAp2VSda1yTWUtv2MyA9lRNbq8hFvuQycUauH1HonEKewqa6rU9gbvTuNnb+d155MejaOzJSGjQW9zvPik2QnvGoRvOqgjqv8WSGitJt/4XCdZOq+/NVZ2pDLmGqpBstwZ8QVf7vZxO2yawPZGQMtH29iVSJuyM8rGysfhXLi4P1lxJ3cVdpfbgPEUkb62tpCph53yIg0+mTKVatmY6hyAdZ474Xe0pmHga/u59Z7pmNhjEnPYIeUNpukvsgTMCMAmxWmaSFctJqsHZxDfNBUXyA8LaRSeHzqvQWr
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SWvUB4X4dosGzUgywdIw3y+9E/SU4I975PbbsZcO4wG2eOUx1818Wqc4SOVw?=
 =?us-ascii?Q?T9qzaW9JQYmYmEeEUXjIjeig6EveMTB+8lOsMCjrl9x1fNNvq7J9KzDs87pG?=
 =?us-ascii?Q?otWPRWYqzroBd9Dy1oNkrhsDUTYaj0jFImXlbnFBQ59bOH4cbr++OMclaP2E?=
 =?us-ascii?Q?W56Bnl/2RM72KN3wSmUvxTnc90ayEKwizbaHalBb0R/RhJxdXFZMuRqFBRqR?=
 =?us-ascii?Q?XdPhVQwwOnTYuOOQbHSuZPzUoQL5idOKSxw+9DcWklYb+04S9PSxx7z7liTr?=
 =?us-ascii?Q?pkpRnn+0LdJ52b1WEUbU4iOuX1OlFjba56aLSz0E0GbfKhvmttX31LrNSe+3?=
 =?us-ascii?Q?MeL4IIXIxBzign7z3HuXNJ473dTkjB2+ebJ/1DrXkTCacIStscoSe01jMG1S?=
 =?us-ascii?Q?mggtSoLGEe9z1EHwDr6l7PEvisPLzP9Gcg25++w7F+bKMPjLTKWjVnfJvKnP?=
 =?us-ascii?Q?yYIVkmXkQmKB4WPa9yikqAzs1xVzdYCRED/MI5lLEXfLCT2O0yog7UbDmCD9?=
 =?us-ascii?Q?95baQgqYsK3S+MtKvUPibPQxTvJN8X/OlFAMqX/7WxnE63V32Gp0bc1unsk3?=
 =?us-ascii?Q?1G0KUB0kLyGbS1pCdO9R5+uxd8SXGEXDRcNNsFbNJpKmWqpQ9uM94uPi9W/N?=
 =?us-ascii?Q?8Q+xA7urXIoWiUr/UrPIwmKC1Gq/yqEaL3XglnNomMmhjmDtLiyHttfuXVXm?=
 =?us-ascii?Q?NIJNb8K8JAVvzW7E7wbK4oEBSRJ8/5SVvBtwwGiTWhqUeIFlc0X/CR3QngjU?=
 =?us-ascii?Q?L/WVAEp8L6o0aFqAEmfMfHnzGKVsOucnoX2O07qxOmkaKK7KUy89qGj9ghLh?=
 =?us-ascii?Q?MXQYNEVsN76hJkgQ66Ud25Dnrdi1gzaSI/Bcxpu2sohLe/VNULzXmNFWI2/6?=
 =?us-ascii?Q?n3J86G4ZeIO5aqCjzbSFmX+eKbu5JUaO7xnY5SRpDQCml3ua5crNsW+yE34R?=
 =?us-ascii?Q?SLoLGwOsRqnaWol8OGmdhrQw8GR4W3+Hi8XjuvvxXbgLz3A62iVNSzoFdOjF?=
 =?us-ascii?Q?WdL2/WePSYlWkbfDoLI+u8w5KNkjlV62lAqxUauwkBYVVo4oRvzjnAdf1S9E?=
 =?us-ascii?Q?ASfLAE68kSvboO6Bwu6ow30n3F8Sti6L48LWn6DqtwtWM83/ytyCEipJ37Ah?=
 =?us-ascii?Q?qqFFKrQPVf3UJuFBkmBgTcbJk4WL4rAsnij4En12Nlu/gaXeofo7qbx9mIj+?=
 =?us-ascii?Q?l4w2HYXsOXFOxor3QVOBdO9XEx99myWbfP9s21tB8U/ORN6D00cW2HoouC34?=
 =?us-ascii?Q?TB7rClrr2DphNt+n+niGp51v1u6tT3oWs9IJ3HCHOhVKGBF7CbCzp3OCMv0a?=
 =?us-ascii?Q?7ClDAQZJ1oFWyQKb4AbewbZRGwqIqhk2YiWuJA35OTOKSkQIactkhXiRmx4I?=
 =?us-ascii?Q?wPOhLPum45TOz3xXCR7Uo3hPSVxTRc9foElTJSk1ZR2un6q+7QNjPosJNSfh?=
 =?us-ascii?Q?F8J/zYmcnvTmK/rNw7NUq9QhmC3wqe0YZGupNDrBiN+DlHdzxdPFa1FXnEUe?=
 =?us-ascii?Q?OSaI7iSlMpZiZKFa4DClAMq+9mpKQJm2puL2TRvMS4IWMD4gIjSlYdaEjap1?=
 =?us-ascii?Q?qiasx3NT5gwnPDBbH/D/tYu4S4Dx6Zh3LJ9G33jCeXgAPP7Fr9wQ6brxfQN1?=
 =?us-ascii?Q?4SMI2BXxzzmNidwF2btVEAb9vCwCznoAmltNFMztu3svbr4pdSvXEtrA+UY5?=
 =?us-ascii?Q?anbelIcHK4/bewNQOdAWQb0AFTKtictWPSBZTOQuKkWXQGkrHzVJNeSUPXsp?=
 =?us-ascii?Q?bkPBAWXFJwQ+xK7LOtpulAHxUHyE7y9VZonHLYss+SM6vD5pQJ7w?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f2ef1ac-74e2-4fea-f8f9-08df61a19727
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:37:56.5951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dSE9L9mNUIBHASiPJPvOmT/jRbCFBn+ZWo+idFz1kbgQ7DnzANJPiH4g0KKqveQGAwXI7671b1xHl5tcsY82mV5lft9bsTsMWkFYIAU8vWXPn+jAIf7cSQRlf3/n9TJo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB114164

From: Shengjiu Wang <shengjiu.wang@nxp.com>

With LDOE high, AK4458 startup after PDN release can take up to 10 ms.
Figure 66, note (2), on page 63 of datasheet 014011794-E-02 (2017/07)
describes the internal-oscillator startup sequence. The figure places
register-write availability after internal PDN release. The existing
1-2 ms wait before regcache_sync() does not cover this interval.

Wait 10-11 ms after requesting reset release for AK4458. Use the
conservative interval for either LDOE setting, adding 9 ms to the
requested minimum wait. Keep reset assertion, AK4497 timing and the
existing behavior without a reset control unchanged.

Fixes: 08660086eff9 ("ASoC: ak4458: Add support for AK4458 DAC driver")
Link: https://www.akm.com/content/dam/documents/products/audio/audio-dac/ak4458vn/ak4458vn-en-datasheet.pdf
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/codecs/ak4458.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 9bc6136e8ce9..2e2d0434beda 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -642,7 +642,11 @@ static void ak4458_reset(struct ak4458_priv *ak4458, bool active)
 			reset_control_assert(ak4458->reset);
 		else
 			reset_control_deassert(ak4458->reset);
-		usleep_range(1000, 2000);
+		/* Allow 10 ms after PDN release before AK4458 register access. */
+		if (!active && ak4458->drvdata->type == AK4458)
+			usleep_range(10000, 11000);
+		else
+			usleep_range(1000, 2000);
 	}
 }
 
-- 
2.34.1


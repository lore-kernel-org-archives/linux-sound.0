Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394990;
	b=r61tlA+wgUlgO4v0NS3ywMiGO97D23mT/2yzJRaj7kBakXrp+QwoUNtKxGXhQOU0W7QJ
	 OybzJKShluq6cJTIYxoy/d1fKT2RecuK3oXdn7/RmTpW3iBBSwdJKZ0cO/8Fd18+rCKDK
	 6x8sHu48NVMrE13WeEPKRaYPMDkDljWB+2fDr5a+7EdFquFOnBPdPlPLnXPwEGgVLtV8w
	 GBgbgEBA5c5CzYRsUBIC0P132cXi4BK8D5A1i5Z0evlyJgZXxqICkJMpEMm5Ap/sfRgVA
	 FUBbRqm2dpj/iphP09DSimVikP6z903Vn8svcbLDaw23d4kRIx8XYGg1lugphD3qp2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394990;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:Date:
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
	bh=9fGem0YVf3JS80qpZnHkLn/x/3EIihh9KKyzijFO7rE=;
	b=eORf7ZMXEeuYnRLa8fbCDaotLA7p+c24pq9Q36ZcooFSkgYqh9lBipTeeTj0yDJaEmRs
	 Kh7q1qbAmySfYjfnzDqZ8Tum2QwcOEqRrTyWU1W55tsHkru0Wlb54GphcDxOoCEyhIy+7
	 M9RWrXzU9gu0eH0+XHeF+f7oOWcgSiFgCmp285b2l7d3dLofqawmTm7siYDeGWopc9kxX
	 eC6XYpsHNWbPDfw6cJ0TrZXWd/iW6NRoCauj3HRVKhQAp0oo64YZmBDQi0CFlVxqPDoqL
	 dX0wCreXggs2YcabuI25VUxr9mtwkR3uzIzvXZXv1CNvsx41VodmsQGN0BHchRvkc8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ktgx0K5w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.13
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010013.outbound.protection.outlook.com [52.101.228.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAD7606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Ktgx0K5w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CeNQ1kKBh3Qy2w8pc/k46FJPecwfcjEFx74SqRufkznYH8kT10W+RZmiIDtM7mQUtbvg6jiAfgPSRK0iqyOD2hUDGHWdbm/GzvJ43bMJ3jg8ulYca3H+TGTHX295FP2/dhKHnx4Atb6Vznm8LGsejt1jlnDE0esBeX+uoLyMcHtLTfucGD8IXfSouANtcx88aG8fymMc9PwelK925eTGtJwAU6b37ixAsyDDjE+fw+SQGPlMVzvwAgennK/irQ1VY8DvH9LGeux8AG6TngL1DBFkH39CD2wEMDyDmdoZFAmrLVbO4ntHiIsmu6xtrrThgfBNN6R+2lwK7YNKntUScw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9fGem0YVf3JS80qpZnHkLn/x/3EIihh9KKyzijFO7rE=;
 b=vMQzQSc2Xg/hwT+Pos+/OZ3YrOQbPwpKJbZUrm7SVhF0LgOASSVWXtS+qBQCFQxgQC67ZLSyHLYkeBaa5vC7K1cnSRQ7PN0c8vHP/066SwqgT+74T7H4/FL5zJy0xk4KUUpJWFSqsPtFX5R0bYLtl0nQgyMJh2J8phCkW8mHYkzZvoCeZR1kdHXcIBxhlypEPbElajxo5MSrzHnmnO16AY+CKDtVwWWLRzh9Lx16HQRgN+BuTylsamQotQvfwsvwlW1TMLmbHZSVYsWG5P0BJS2ebR/7sHdkZmqPF7wD1LQPMee5XXMbWdCtx55X8cZKyW3zutF0sksY08C0Sg6OOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9fGem0YVf3JS80qpZnHkLn/x/3EIihh9KKyzijFO7rE=;
 b=Ktgx0K5w0J46lxYWkb7uqRykdYiu/bWjIvmCHE0YnR6kao9WOpM1nzhmpPZ7TTaF1uLrZWPe9u27JRnJJdudOitPdbnlayhxMYZ+i/Hv9H9Lzo82D37RGS5NPL7Ec3eos2lmQ+NvbAzAbzt4DOys3iUABHYjlnnxQDYkm9nSPqg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:23:08 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:23:08 +0000
Message-ID: <87wlp9yhuc.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 24/26] ASoC: soc-card: tidyup for_each_card_components()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:23:07 +0000
X-ClientProxiedBy: OS7PR01CA0049.jpnprd01.prod.outlook.com
 (2603:1096:604:254::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ce70f48-272a-4e2e-0808-08df5b2c497f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	lC3sunCSkyfG3i+R3mMWWchJUQIZwSWcExlXpw4EA1I2WbjxzbrdhBl6naK+MlOB7IbY6Zmgz06n8OX4zT4ntCHeY4e0O8TuibCj9le5Q8trlLCzYjDHO8pY9Nb/KNJuTyBlidERjoN5R/Bpr0JW0jI+k4VLvOlcHdrMMgvFW/bEccbPb/wjuwhy2ctBrefUMtNJ6RskARmPix/VUjr+RuMVtXThspFPR5X9DxwIuKeiqgkZr3zZH6VbpY38EtuntNgWXqWxRruMCS2IPUT3ykBEHC20AwfQ6zQHStOEC5udXuoeWGf/VpLUShHbYMN0sGRl7+TQjC9pMRAY1bi9WlObH6p2Lju7HYlMqP7xFnzZlgcF4IxiQzhYeRBgxAOwQ9cuuBP/cfB5te02ax9wabM2B0P+zfJj1HLfJRHPbpwRVQpUAJGx1acydQGvcXo0MOk3iSd/PE/1S9iASxhHEkZzkFyEfsMMRRERavbX1PZzCJlwNqEX+hUL4eeogB68iZ2jEdw+2q8wLMaE1m9K1Xso28Pv9vqXTKIj4vvgI+r7AZN5Y/fbTJcKkty2hYCuFsmqKqzdC48dFpkjr39/HwvMPSFTKgP+c7TX0ZVUZnUH3tMI2eOPh89rXUc2jo7Ziig1R9cjHQwFU/qPZialQ2yNrr3nV3+x3KG6wvxMJVRuIARQon1IAD6N0+XT/XWDrEmWYPU1fCIgCPMfxVZDMfL8QsmkdWYeEbV8Xnh9lqA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RBhXsgTO5LCzR/43mwLW4MRU0rGGQl+322Mpx/tAbQFnWuFDdA5S0Y8tiyqZ?=
 =?us-ascii?Q?E6kv7poLaf+TCPWQAxNn8YXYNRu1cfXql6hO1meSMLUlfosQkpTlxN9Pv7lF?=
 =?us-ascii?Q?kh3BY3lkTQu5IrP2Q6NXzeOjPQ7p0NWVS+dhIvQv7f1g6e8tTg943rj3l9ni?=
 =?us-ascii?Q?z1us5AIhN3fhxsBbj9eEuMABxoLOKPtzF53c3b3u3TuhIMWrr+pceID5ppRd?=
 =?us-ascii?Q?TxozUHe/mzyfxf49KbrAq9YpyXH+CBRdW21WJQQHJPKp8MbvSYw6E6Xu7UYP?=
 =?us-ascii?Q?Fl3KCWtURUcSUEWEG6hCczXT+/9ttjaezdZLzGGcot7eunnRtB1n/n1hJWsz?=
 =?us-ascii?Q?HX7o6sg4XLMSYXnPqQ9iR6VcZkj66QFcKr9NEKgsDk2o/+Q8os63Rc6i7a7A?=
 =?us-ascii?Q?SVPRAzTTFAMiCiCkZ0+UhBNPuUEDg3blKajEwUj/3DkppEwnvrQVJAaEzcNE?=
 =?us-ascii?Q?oI9ljTxzbG4+bf8h3Q0a1HCbJDF33UCJYh0jpXRWPVlboYfg8eg3NqQjbDAC?=
 =?us-ascii?Q?lB/xi+nwl+aFWVmB2hNoSRsO5gtj7nlpIH8fnFfD8WWqnPIYaNR14WGXWnlM?=
 =?us-ascii?Q?vt9YEE5biPM/cnQ/XA/uAe8uE2NKlKJIqlfQaiLwAap0RT/raV9afQpqI4UM?=
 =?us-ascii?Q?IMzhES8MBbqsg+BWxPj4rMLk7tn6BX81cfmm42fe9mexiYoMXcbZ1+pRQ9as?=
 =?us-ascii?Q?zbR+KBs5IfYA4KvH+Ht6U81Dyit99aq8zCB2WW4pTnQUNEabjnzc4PPzECL3?=
 =?us-ascii?Q?0qiwyBJhR2ghnt4TAHtV6HSGK3kups7IEh/6TkwsayLz87CyOZC3f2kAr9zC?=
 =?us-ascii?Q?lyAQvB5eRWYHvbB1Fn+yjlwt5JwnjtV0uwTbhuf0kmogqQkA20eXqyVDdlRx?=
 =?us-ascii?Q?cxfrQBbuADIoYSoPBPjhl2eR0q1ZYOFLyTNAVaWZ3ws/5VS2JgPku3ksylA8?=
 =?us-ascii?Q?T/xTNRPevnuFLFVi82JGLsLD6k1pXcC9l+uCaVnsy8Hn5k51kjiMAxB1UHbC?=
 =?us-ascii?Q?aataaPGyvPB0TXiPsk5zbAs14Px6o1kGUwdSW0KiM+5iaT/rnjefldyL3cxL?=
 =?us-ascii?Q?9y71ihYiRK+0w3lUlSweOWFHyQyDaMZsBBxDmFRitPcKE2gwYSyFXj9QUiV2?=
 =?us-ascii?Q?FwCcmwk7XW7xQNBZoQaOjvBq/apB20KJ1UxniIKB/MSJeb3tu6WMD36VRgxS?=
 =?us-ascii?Q?N/MLsaM77j6pxphM96iKULJAKUwPVhlouhoSd+lsFLRb3AG35lFYO/8ttwG+?=
 =?us-ascii?Q?2Pih4or0p4biQznz5NFzTX7DlFQtFkbd/m/v94S0AZo8A9TJAPSREszFeeDs?=
 =?us-ascii?Q?T0OpfTp0dbure340Mzn8QB3g7NrXv+dWuIv6fyXYyZtbJetYz7kTn4Bdntm2?=
 =?us-ascii?Q?QA3E8H7M5TJPZDteZAEbI3+fPEB0ZTOmGXZSlNWLBLSCYM0kd2YtJkMe7YaZ?=
 =?us-ascii?Q?8WMhfFJkE7JhTXhcswjUICiGg7UX3vrrYdIi2s8EQ6oNW6muIA9frMVvRUw8?=
 =?us-ascii?Q?77b4g3e/BGBK6Y+FhMtRyRUyOLUgTOZn5DWc/zyle706ikYF5fnANWLWuNbq?=
 =?us-ascii?Q?4IwTEs31s09/WSMNMI6crgfP7DSKMsaCTEiLu0OX6o6LOOmbfDmU6/kGBMPn?=
 =?us-ascii?Q?vAkDNyvnvmSe7XKC5jD7o8GSnZfGKmaR8iFGXE7Sy+YBc+vrg9gGQRV9kXaP?=
 =?us-ascii?Q?xUv/2CPj4JITbIXwmO6oDiP7+feQhFsfWNSgdUaAKEwRi9I4b1M5R7s0V/dH?=
 =?us-ascii?Q?aGgyXDw7oUubxBIHtUF8WUrHrep16VNfaQk7pRN5BawjAGj0m/JC?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ce70f48-272a-4e2e-0808-08df5b2c497f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:23:08.0243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wgmOgyIOZWUm/b+AX4W7c5SPGgpTclNi0iPktPnSzp1ZjK30/Lqse/B7nrw+fucd04apjTkycS15BN1Z5YLXScGxPjvAXP3Ak5uZptcLJXce7hQewRWar59gaETuRKfk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index a5dc31c97796c..73532f59866a7 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -256,7 +256,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     component = _comp, _comp = snd_soc_component_from_aux_list(snd_soc_component_to_aux_list(component)->next))
 
 #define for_each_card_components(card, component)			\
-	list_for_each_entry(component, &(card)->component_list_head, component_list)
+	for (component = snd_soc_component_from_component_list(snd_soc_card_to_component_list_head(card)->next); \
+	     snd_soc_component_to_component_list(component) != snd_soc_card_to_component_list_head(card); \
+	     component = snd_soc_component_from_component_list(snd_soc_component_to_component_list(component)->next))
 
 #define for_each_card_dapms(card, dapm)					\
 	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
-- 
2.53.0


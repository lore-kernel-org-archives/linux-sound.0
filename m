Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847833;
	b=WQXAo+OWLRuuh6Bqpg6+qgNvM+zQgFVLLhWkB/VtKqEgTIeYWnP9U9hmjmEB06y9xBXR
	 JIAYZ8mnAUTXYD0uDN9VPns/8TPxiTz9kJnsDY5QYrIkB6FhBNlCLwlYBs9tV4JYs1W/7
	 ZM6fxR1zEo7AYZ01OHZLwIfbVHrjVkVvm97PxeMt2Puu3LL1k0YTko3ZeT8B9/rFlyb14
	 vBPrUqIKnUVXgfQbB3ScZOZ+ZSuJgi76pQfXpDs0xkN2VXgtKJyo4+N6PYvjG8gfhi/9Y
	 Wnojmq2/5hjnCq7cMfkGEfPZPRck+YYbvZxMz7UE7xQw1rnf5vQUr8bDp7H8ODySbcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847833;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vLu9m4OBCqg7fppfZN6RGvQ8vJa5KTnxF5a3x40k7LY=;
	b=Y0SmhS93eHRUldDt0+dSUBTpvkVOVIvuaSYSjrfMk4rPgsXWs+m5uWe8mJhee6aR4fEC
	 rsXqlzs0JuiKkhZwYQ8TF0k3SlOOTcLdbPJrpwgmkkMCJJ0Tz3KLhV30q0du5waukWN0t
	 0F2br4TP2OemQn5i8lCyRu9pJYPXzGGSEmKmmEc6G9JNRumhcA9V+54dOZztYpoNGL8ID
	 qpoJKHlHI5nbKxPoeydaIKrmsvpDZ/yOUumAfTxXemqq4JUCxbN39v6pPn6M16mtO4aU0
	 O5EX9d5Oi49FH4yZo6iShR1mYUtn9WAY6FLiLJ/rrQTHiIBzbU0DPz0n18Bkfv7ECZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3D4606A336;
	Mon, 21 Dec 2026 10:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: be163502fd2611f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4bf453a7-2905-4f53-be9f-6a106d62dd40,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:b6b209c0fb7739dfddc557a8738860ca,BulkI
	D:nil,BulkQuantity:0,SF:80|83|102|817|865|898,TC:nil,Content:-10|-8|-5|14|
	50|99,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: be163502fd2611f19a56ed5b684f684d-20261221
X-User: aichao@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <aichao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 110168178; Mon, 21 Dec 2026 18:10:26 +0800
From: Ai Chao <aichao@kylinos.cn>
To: perex@perex.cz,
	tiwai@suse.com,
	zhangheng@kylinos.cn,
	dnaim@cachyos.org,
	damien.dagorn29@gmail.com,
	kailang@realtek.com,
	habilerenturker@hotmail.com,
	sean@starlabs.systems,
	songxiebing@kylinos.cn
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH] ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42
Date: Mon, 21 Dec 2026 18:10:23 +0800
Message-Id: <20261221101023.2609389-1-aichao@kylinos.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [Severity: Medium]
> Was switching the fixup from ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS to
> ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE intentional?
> ...
> wired there; otherwise, the commit message should explain the change.

Intentional, not a regression.  The codec dump confirms NID 0x1a reads
0x411111f0 (unconnected) on the G42 -- both init_pin_configs and the
live Pin Default show it.  The previous fixup,
ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS, borrowed from the Acer vCopperbox,
was over-applying: it forced a line-out onto an unconnected 0x1a (a
phantom node) and redundantly overrode 0x14 (the BIOS default
0x90170120 is already a valid internal speaker).
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE touches only 0x18, which is all this
machine needs, and the 0x18 headset-mic-without-jack-detect behaviour is
preserved (AC_DEFCFG_MISC_NO_PRESENCE is bit 0 of the misc field;
0x01a11130 has misc=0x1, so is_jack_detectable() returns false as before).

> [Severity: Medium]
> Can matching subvendor 0x10ec in alc269_pin_fixup_tbl false-match unrelated
> ALC269 laptops?
> ...
> Because alc269_pin_fixup_tbl runs before alc269_fixup_vendor_tbl in
> alc269_probe(), a false match also preempts vendor-level fixups.

The concern is valid in principle, but on this hardware 0x10ec is
unavoidable and the PCI SSID alternative is strictly worse.  From the
alsa-info: the codec SSID is 0x10ec0000 (Realtek's default -- Haier did
not program a custom codec SSID), so a pin quirk can only match on
subvendor 0x10ec.  The PCI subsystem is 0x1d17:0x3288, the Zhaoxin
KX-6000 HDA controller's default subsystem, which is not G42-specific
either and is already false-matching in the field: another Zhaoxin
machine (0x1d17:0x3288 + a non-G42 ALC269 codec) picks up the existing
SND_PCI_QUIRK(0x1d17, 0x3288, ...) today.  Reverting to the PCI SSID
quirk would preserve an observed false match, not remove one.

With both SSIDs generic, the pin configuration is the only G42-specific
discriminator.  The pin quirk is registered with match_all_pins=true, so
it requires all four connected pins (0x12/0x14/0x15/0x18) to match
exactly (association and sequence ignored) and every other pin
(0x17/0x19/0x1a/0x1b/0x1d/0x1e) to be unconnected (0x4xxxxxxx).  That is
a much narrower signature than the Zhaoxin PCI SSID, and it does not
match the non-G42 Zhaoxin machine noted above, whose codec/pin layout is
not the G42 one.  The 0x10ec subvendor is the real codec SSID and cannot
be narrowed further; the discrimination comes entirely from
pin_config_match().

Net: keeping the pin quirk with ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE is
the right fix -- it both corrects the G42 fixup and retires the PCI SSID
quirk that is the actual in-field false-match source.

Thanks,
Ai Chao

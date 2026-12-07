Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635657;
	b=X60qQ62KqD7QN22BSY+GTdKSyZE+CbJfLLV8izxp5zzene1s01Ug3FuV85PTRZ/d+yF6
	 0ESm924gkf9ICTCAZlQcFFsLRHe354LgNz6/gjjhV46O89+e6SkWwzATixtXiWV8D7WGF
	 quTPXiUd8k2Ea1E6xScekhz2mjSAvdepBJ04377lhqRRu+TyXgUzfObS1pO69pM9AXH/M
	 DqY5tiuHbu5xfqc8uECkwE6lxrRiMh0WoaDub+i9yasdClPL489YFzGpY6gMgD+2da6qA
	 Xki4v8PqrRRPabC5qXciAj48hsOy3qM6JqLchf/VBVleZ4RcEzENXLS7elDU3YLNwLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635657;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=4WScXrY95YAxb43wc7LWmDw9GCaHn42uNYCARyu3aYw=;
	b=SHFECiVsCopQwKUm6Z6TyQW5oE2vVYfuUT23AKtmTvMw2hUmty6cSq0T+z3HK/I2urZc
	 zj6SmZYFR9UoObFwoiug1f67o8Li5XdWeokm1xc996eoFnSePSFSUDHLyn99fq5Hp1REC
	 ZSHJyuklMqcwKcdhkuhD3pu95XxHmqx+ng82R3JP/NpjxtWNk8w1GxrayOJUvGhRS1Oyu
	 7OBYiNM6EUqj2VgoSytQDHzLoMWB4sHBLUPuxTFpamK6lSIqq1I+3oTP34v18u4z469hk
	 BPjFDkLP5zWBJtzUXXTDJaBmzxV6ppkaIkUHBFoOJ0CFJ09cPdqLbTZOeY0fmQ5Zhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cmPllqOC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j1J3GGA8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kCcUTQXl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=82WhZNc8;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BC0606A322
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BC0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cmPllqOC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j1J3GGA8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kCcUTQXl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=82WhZNc8
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F07E43F196;
	Mon,  7 Dec 2026 09:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635227; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WScXrY95YAxb43wc7LWmDw9GCaHn42uNYCARyu3aYw=;
	b=cmPllqOCfB9aKYk+6UYDCLgouyj1VlmuEmpPRqat3jopfG5HC+iA4MMxpxkVONZtb3eXz2
	+9WK2HG9tbiTDc/B1rntwx3LcVCmqiUUEuwgx+n3ihgM3dlrxEuqY/6ZmD3SmVR/GA1UtF
	FBHWFouNxLugPBmT9SHuqSj52979HBQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635227;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WScXrY95YAxb43wc7LWmDw9GCaHn42uNYCARyu3aYw=;
	b=j1J3GGA8q0zseUVMvDZF6nsNWSDHq+aCiVMF8kDt1ocs3kcVBkEf8ELcOmcoczZI2VK2Dp
	GvoSCoSDDqhW5vAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kCcUTQXl;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=82WhZNc8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796635226; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WScXrY95YAxb43wc7LWmDw9GCaHn42uNYCARyu3aYw=;
	b=kCcUTQXlltBQoChA/IeQMXQRmaEDge0wynaKQwE+AoeemMvfgN18+igJLLJE6NOTSv3W5I
	SXWquxJh64hYCGBFem1maVcj9MmSGjXsVje57le72/VpdT9ni5RKrkJ12qe0jKMLgOlcz0
	TbzJ5dA1Uw6WOQejrRAJCZBzR00ckg0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796635226;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4WScXrY95YAxb43wc7LWmDw9GCaHn42uNYCARyu3aYw=;
	b=82WhZNc85FwnJtmYyacbuxEQtybdjr3cYW9gu8P9HTkOxeG+53MANtmAehML43ETYlM32W
	HDL/q9Fs7c29BqBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B023F1352B;
	Mon,  7 Dec 2026 09:20:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +Nv4IFp6FmubKAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 09:20:26 +0000
Date: Mon, 07 Dec 2026 10:20:26 +0100
Message-ID: <87o6axqwf9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Salih Efe =?ISO-8859-1?Q?Erg=FCr?= <mail@salihefee.com.tr>
Cc: tiwai@suse.com,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Limit microphone gain on ASUS UM5606WA
In-Reply-To: <20261206145651.21005-1-mail@salihefee.com.tr>
References: <20261206145651.21005-1-mail@salihefee.com.tr>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: F07E43F196

On Sun, 06 Dec 2026 15:56:51 +0100,
Salih Efe Ergür wrote:
> 
> The ASUS Zenbook S 16 UM5606WA (1043:1df3) exposes internal microphone
> boost settings up to +30 dB alongside ADC Capture gain up to +30 dB.
> Using both at their maximum produces excessive gain and distorted speech.
> 
> Limit the internal microphone boost to 0/+10 dB, preserving the native
> 10 dB step size, and cap ADC Capture gain at +24 dB. Apply the same
> Capture limit to all three ADCs to keep the shared capture control
> consistent. Preserve the remaining amplifier capabilities and the
> existing headset and speaker fixups.
> 
> Multiple combinations of Capture volume and microphone boost were tested
> on the target laptop. Capture +24 dB with internal microphone boost
> +10 dB provided the best compromise between speech audibility and
> clipping in those tests. Higher settings caused more clipping, while
> lower settings made normal speech too quiet.
> 
> Capture gain is shared with the headset input. Headset recording remains
> clear and sufficiently loud with Capture +24 dB and Headset Mic Boost
> +30 dB. Automatic switching between the internal and headset microphones
> was also tested and works correctly.
> 
> Signed-off-by: Salih Efe Ergür <mail@salihefee.com.tr>

Applied to for-next branch now.  Thanks.


Takashi

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111518;
	b=eguSZ5fDDwSCHK6WXiyhxS4AGAkGVmla0yesV+Uifs92N54PyYBgYyUmqlp0Nt5lHR1M
	 hDwXR3cTVpxWUYCJ09SSvvqXdw0rqRLchSq/GMKdBfYj7cWJV95wgmH/9oNN9UQBwlfQX
	 yAi43pPPs14B39ck/5BsFYiJL2DTMJTtdmHu6wGd72TthGsCYp+r5ygTmJVNscNO/NrDv
	 q3ZwkEcWmQo7WKIxPVm2XnXiJpSJ75JkE8kDzNEXc8ObyJoTX1gj9lgxurVb8zbyWmA15
	 PcRFVPT64sJfMSe8/BIKnU4WD8giNiJmctMYtEme2zxtlDo2q5VCWXLM0S388WgXC/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111518;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=O6S8jPFO27plVwH9VeTElq0UktM7bE7tsYoRF5pLaoA=;
	b=sj/S9W0vE+qtlBbTMrtXNap5VaTE8HbhKR6uZvl74xROMfkf06anChmExNxB/CXQwBKY
	 eXE2nvbdSkguwLe9rIXHcSd8JxcHZpe2PW6KOgSlKZ1vbW/p0z24QuY8+AcVFl4Apz93n
	 mQUPdeexmUNi+WF0/VeovmBKJm5N2KgIVyq5FdPtr8BeJVCRV6vLa/GSwLv2N+v0EXIb3
	 gP7T0M9dwOczwv/Q1nwpsLEZzeScfxdpfALgNqjXP2xQ1cjZQ6S7FOGBBLYoIlbQ685OH
	 79i5gwOv3xbi2/wOA6/d89ibcuAXtjqfa5Q7IEeE6eWPBKmBsZJPtwE8hg43AGDuhUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D0AQvBl+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s3RFCgu8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D0AQvBl+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s3RFCgu8;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11E9606A31A;
	Tue,  1 Dec 2026 07:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D0AQvBl+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s3RFCgu8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=D0AQvBl+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=s3RFCgu8
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 07397223A2;
	Tue,  1 Dec 2026 07:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O6S8jPFO27plVwH9VeTElq0UktM7bE7tsYoRF5pLaoA=;
	b=D0AQvBl+oVh+SH1NnL0nhkNHU6piWOq0aIgG8HcEKEHPjt1y7qV2PHMQ3cI9daHujd6AWN
	6IqpVijQTTM5Km+X0ZHKPgF0kgdwLArtTQ2HM5npy6sjHw1J7U5Iu0a10lRDnruAzjUX3D
	w/440VyuwCeVMELaVr1sG+lMPQOxMBI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O6S8jPFO27plVwH9VeTElq0UktM7bE7tsYoRF5pLaoA=;
	b=s3RFCgu8b3yq2i4FlyjVzUl0CQ5mYuvBiJIf0p2qDSzs67oQPZZUYh4thhlIyFkmaV0AuE
	ImZj2vffrr/cVGAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O6S8jPFO27plVwH9VeTElq0UktM7bE7tsYoRF5pLaoA=;
	b=D0AQvBl+oVh+SH1NnL0nhkNHU6piWOq0aIgG8HcEKEHPjt1y7qV2PHMQ3cI9daHujd6AWN
	6IqpVijQTTM5Km+X0ZHKPgF0kgdwLArtTQ2HM5npy6sjHw1J7U5Iu0a10lRDnruAzjUX3D
	w/440VyuwCeVMELaVr1sG+lMPQOxMBI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O6S8jPFO27plVwH9VeTElq0UktM7bE7tsYoRF5pLaoA=;
	b=s3RFCgu8b3yq2i4FlyjVzUl0CQ5mYuvBiJIf0p2qDSzs67oQPZZUYh4thhlIyFkmaV0AuE
	ImZj2vffrr/cVGAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A4166134E9;
	Tue,  1 Dec 2026 07:51:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TEjsHpt8Dmt4LQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:51:55 +0000
Date: Tue, 01 Dec 2026 08:51:55 +0100
Message-ID: <87bj751lr8.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kailang Yang <kailang@realtek.com>,
	SungHwan Jung <onenowy@gmail.com>,
	Breno Baptista <brenomb07@gmail.com>
Subject: Re: [PATCH] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
In-Reply-To: <20261129162120.38166-1-nguyenthanhnhat397@gmail.com>
References: <20261129162120.38166-1-nguyenthanhnhat397@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,realtek.com,gmail.com];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Sun, 29 Nov 2026 17:21:19 +0100,
Nguyen Thanh Nhat wrote:
> 
> alc2xx_fixup_headset_mic() configures vendor COEF 0x45 for CTIA
> combo-jack headset mic routing only during HDA_FIXUP_ACT_PRE_PROBE.
> Because COEF 0x45 is not preserved across S3 suspend/resume, the
> headset microphone stops working after waking from sleep.
> 
> Commit 655a830a248d ("ALSA: hda/realtek: Fix distorted headphone audio
> on Acer Predator PHN16-71") pulses Reset HP JD (COEF 0x4a BIT(15)) on
> HDA_FIXUP_ACT_INIT for Acer Predator PHN16-71 (Realtek ALC245,
> 1025:170f). However, restoring COEF 0x45 alone (0xc689 -> 0x5289) or
> pulsing COEF 0x4a BIT(15) before restoring COEF 0x45 still leaves
> headphone audio distorted and the headset mic non-working until the
> headset is unplugged and replugged. Restoring COEF 0x45 first and then
> pulsing COEF 0x4a BIT(15) restores both cleanly.
> 
> Add 0x10ec0245 to alc_combo_jack_hp_jd_restart() and invoke both the
> COEF 0x45 update and alc_combo_jack_hp_jd_restart() during
> HDA_FIXUP_ACT_INIT in alc2xx_fixup_headset_mic(). This makes the
> PHN16-71-specific ALC245_FIXUP_ACER_HP_JD_RESET wrapper redundant, so
> remove it and point 1025:170f back to ALC245_FIXUP_ACER_MICMUTE_LED
> (which chains to ALC2XX_FIXUP_HEADSET_MIC).
> 
> Verified on Acer Predator PHN16-71 with a custom build of this tree
> across cold boot, S3 suspend/resume, and unplug/replug.
> 
> An AI coding assistant was used to analyze the codec driver behavior
> and interpret COEF register values.
> 
> Fixes: c8c0a03ec1be ("ALSA: hda/realtek - Fixed ASUS platform headset Mic issue")
> Signed-off-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>

Applied now.  Thanks.


Takashi

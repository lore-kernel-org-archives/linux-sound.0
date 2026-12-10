Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893339;
	b=zw9QtZbnphFE/t349sGtG9xHCActF3kwR69++ySAtOxtcnW0LiBjODBRa+kORTgyN0Fr
	 J2nKktepoM9dEN++vpi05O3FJkZkRWYA9cK9h+KaKslpjsozakc8WIXzuLDvEUa/4+5/H
	 3BVLvxVMc1TLUaA6fGVUjP2nTTTzUT8txVJhcwTITAp1958DeQnyNtmYMokHM1NWSG+YA
	 rMPWnLTr3+kwSNlyO2CyRahDQcmjF9t8pnrZkjYmNi5GjYjrqCq0OngHrCUfQ97hmt2Ll
	 cBh5LORQExx+txM/OikkKktLaa/YUaCLpOSgaWSanTMlGJq1zFvztAc0SLcGya0FKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893339;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=/NFWJ3IAn2UR+K5rBCLdlztrWBR1+nWFyROD9YuZDHM=;
	b=xj9QXc8wB1gO3QiMJDY3F8Dn6U/sO71pa111KeNasaNzn+aq5x+KdP8TGu2HX9QY2e40
	 1pBrLObmG6JZiNx2fPn6RzMHte2i5K6vzgexXuotbv1TG/m6KBykF+c0EwRHDuOvUZXSe
	 iFw3p1rTUhDCrmX09ul8LZpYXyMi96/vpFA+qFqEH1MfdNSyD693+ZfgJ4HaTAyvvbF9Y
	 p40a+PslbU1omYLYqjf+iQ86AyudtP/ArecF1F/EVK+eP/TxfIO+pMZDh3aXrRgNxNMfr
	 2urI30/bY6TvQymkZn+eVoabmnGNBMosUUpAJfSxG5QEDwICZVPKEC/ZrKVEcRwrHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k3wjPW2T;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MkXVagW8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k3wjPW2T;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MkXVagW8;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DD9606A330;
	Thu, 10 Dec 2026 09:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DD9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k3wjPW2T;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MkXVagW8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=k3wjPW2T;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MkXVagW8
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 83C491F805;
	Thu, 10 Dec 2026 09:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796893336; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/NFWJ3IAn2UR+K5rBCLdlztrWBR1+nWFyROD9YuZDHM=;
	b=k3wjPW2TaIoGN3YWTFcw3O+8SBJZlxYu7nnQL84VUHH39JOKvD6rzmdno+7kCBQepGDrf9
	S2NcM59VDNnr23catOAyq/Lhz9Zan64U7ERgIPFx/oVQYqrJ2vJmdys9ZdrxUN1qzDmPsF
	y7xXh/QpuywOqtUt2t2tlSak+4PGAS4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796893336;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/NFWJ3IAn2UR+K5rBCLdlztrWBR1+nWFyROD9YuZDHM=;
	b=MkXVagW8Ez5ake/qROOqToaC5yOB5Eg5G9gVla3FR/UYkzTiKkYHOTUzPTM0NoFhO8Vmv4
	yl3h/TaNHVq2eABQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=k3wjPW2T;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=MkXVagW8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796893336; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/NFWJ3IAn2UR+K5rBCLdlztrWBR1+nWFyROD9YuZDHM=;
	b=k3wjPW2TaIoGN3YWTFcw3O+8SBJZlxYu7nnQL84VUHH39JOKvD6rzmdno+7kCBQepGDrf9
	S2NcM59VDNnr23catOAyq/Lhz9Zan64U7ERgIPFx/oVQYqrJ2vJmdys9ZdrxUN1qzDmPsF
	y7xXh/QpuywOqtUt2t2tlSak+4PGAS4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796893336;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/NFWJ3IAn2UR+K5rBCLdlztrWBR1+nWFyROD9YuZDHM=;
	b=MkXVagW8Ez5ake/qROOqToaC5yOB5Eg5G9gVla3FR/UYkzTiKkYHOTUzPTM0NoFhO8Vmv4
	yl3h/TaNHVq2eABQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 36381132DD;
	Thu, 10 Dec 2026 09:02:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vocnA5hqGmsKCQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 09:02:16 +0000
Date: Thu, 10 Dec 2026 10:02:15 +0100
Message-ID: <87qzfp8q5k.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Derin Eryilmaz <derineryilmaz0@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X
In-Reply-To: <20261209162558.858772-1-derineryilmaz0@gmail.com>
References: <20261209162558.858772-1-derineryilmaz0@gmail.com>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 83C491F805

On Wed, 09 Dec 2026 17:25:58 +0100,
Derin Eryilmaz wrote:
> 
> The HP OmniBook X Laptop 16-bg0xxx has an ALC245 codec and reports PCI
> SSID 103c:8e60. That SSID is already listed for the HP OmniBook 7
> Laptop 16-bh0xxx. The current entry sets up the speaker mute LED
> through COEF 0x0b, but it does not configure the microphone mute LED.
> There is no micmute entry in /sys/class/leds and the LED never lights.
> 
> This fix makes the microphone LED work properly, confirmed on my device.
> The same SSID is shared with the 16-bh0xxx, which I do not have.
> 
> Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>

The patch couldn't be applied cleanly.  Could you fix your mailer
setup and resubmit? (Or use git-send-email at best).


thanks,

Takashi

> ---
> sound/hda/codecs/realtek/alc269.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index d4646f0..3477420 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -8132,7 +8132,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
> 	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
> 	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
> 	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK),
> -	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED),
> +	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
> 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
> 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
> 	SND_PCI_QUIRK(0x103c, 0x8e75, "HP Trekker G7JC", ALC287_FIXUP_CS35L41_I2C_2),
> -- 
> 2.56.1
> 

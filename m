Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827867;
	b=4J/N11bvVkEXnmdyUWop/kxDLHpOlVdT/vBD7vVwjI6KmJCJROT2S0hElG5rtktCHjCn
	 Fa+P9nz50/ccXtZr8dYkfoh80KovvQoLN+ENVX7NNQ5x1acmZqogJBwtnO/mdxI/XVG26
	 h0Ik+VMTkcHeCcvkxD1JpOTUPOvnP7FICOrff4p5TmF61x/HxTYoLSfKW2B07aMFXruEk
	 YqZHSnnY9bA7C61wKg6eYh5kw8qkXWdZ229g0eeDF/dZaENuItBM2XNodnbc5QllIfKZE
	 5X5xy5mN1JwwZ/2/0tCK/QJ9DnoD1ANCUxccaD/uIzmEhz4kGg4h2x1BkByNGRNSoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827867;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=KWKM9nRcyVmqj2DAF+Y1jbm4b828K5RBms1ujcxCymA=;
	b=5fekJ0QI5rF5ObbXYHtGQQrVzAig0vPJiF1ytccTENnz5bJCxaBXXNJ6Za3b/xtcUiuA
	 f/+KO5xEJr8fAHTepjt/22ukdDgs9p/TjpiT12ufUyKNA4jXgALNNPiYGhe3bq+JzeELu
	 OI7tYSN/rCeHtlu/kXPrt85FbR29RHT7zDkByJr3UZe0N2azYMR+aGwbkB4PwXwYbOnx3
	 MDjcXSiwOldx+Kh26bYgzV0i6yLq+si80XtwxYSeLJdWy2KHF9R1dqQLj0gCwsD4ZAZpI
	 n8jN242s/ZjJ8fb4TBEzDoLyJ17SSsAewJOtJu3eWAwf97yaiTZZHa35PeOA3yWMFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="rbjTmkc/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/sf/VI+Z";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="rbjTmkc/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/sf/VI+Z";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2D3606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rbjTmkc/;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/sf/VI+Z;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rbjTmkc/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/sf/VI+Z
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 64BC6222B4;
	Wed,  9 Dec 2026 14:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827864; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KWKM9nRcyVmqj2DAF+Y1jbm4b828K5RBms1ujcxCymA=;
	b=rbjTmkc/abYw+sQoUxjqu5jphFC4r/G4KroSX1W8PiTx2jp/ll6lgD5oZSr8Sblc38LsfV
	Bns5T0tybg1AbAH7TYHcjuAqc8P9KJDZrEFhp4aJkzGmj3j94oq72Wv3o0ErjOBLefGA80
	y8HH4i9RmdBu2wVp1BJqQPEaFPNcOJM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827864;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KWKM9nRcyVmqj2DAF+Y1jbm4b828K5RBms1ujcxCymA=;
	b=/sf/VI+Z9Jyk2I46Bc9HUWzZmf8ZcN82JU/a5WoLjv1OvEl5FfHyy3J1oq9WbQOWIMzz5e
	GG/Beo08oRXObtDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="rbjTmkc/";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/sf/VI+Z"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827864; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KWKM9nRcyVmqj2DAF+Y1jbm4b828K5RBms1ujcxCymA=;
	b=rbjTmkc/abYw+sQoUxjqu5jphFC4r/G4KroSX1W8PiTx2jp/ll6lgD5oZSr8Sblc38LsfV
	Bns5T0tybg1AbAH7TYHcjuAqc8P9KJDZrEFhp4aJkzGmj3j94oq72Wv3o0ErjOBLefGA80
	y8HH4i9RmdBu2wVp1BJqQPEaFPNcOJM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827864;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KWKM9nRcyVmqj2DAF+Y1jbm4b828K5RBms1ujcxCymA=;
	b=/sf/VI+Z9Jyk2I46Bc9HUWzZmf8ZcN82JU/a5WoLjv1OvEl5FfHyy3J1oq9WbQOWIMzz5e
	GG/Beo08oRXObtDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ED00F134AB;
	Wed,  9 Dec 2026 14:51:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9ohDMNdqGWseWAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 14:51:03 +0000
Date: Wed, 09 Dec 2026 15:51:03 +0100
Message-ID: <87o6aua4o8.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add quirks for new HP HDA audio platforms
In-Reply-To: <20261209002456.282347-1-acelan@gmail.com>
References: <20261209002456.282347-1-acelan@gmail.com>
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
X-Rspamd-Queue-Id: 64BC6222B4
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,kylinos.cn,gmail.com,realtek.com,cachyos.org,vivaldi.net,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[10];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.01

On Wed, 09 Dec 2026 01:24:56 +0100,
Chia-Lin Kao (AceLan) wrote:
> 
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> 
> Add SSID quirks for unreleased HP platforms that use HDA Realtek
> codecs.
> 
> - Intel-based 14/16 inch models (0x9038-0x903d, ALC3247),
>   including the 5MP-camera SSID variants -> ALC236_FIXUP_HP_GPIO_LED,
>   as on HP EliteBook 6 G2i
> - AMD-based 14/16 inch models (0x904c-0x904f, ALC3247) plus the
>   shared AMD audio SSIDs 0x9050/0x9051 ->
>   ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF, as on HP EliteBook 6 G2a
> - 13 inch model (0x8f2f/0x8f30/0x9035, ALC3247) ->
>   ALC236_FIXUP_HP_GPIO_LED
> - 16 inch workstation (0x9032/0x9033/0x9036, ALC3247) ->
>   ALC236_FIXUP_HP_GPIO_LED, as on HP ZBook X G2i 16W
> - 16 inch workstation (0x9068, ALC3315 with 2x TI TAS2783A I2C
>   amps) -> ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED, following
>   HP ZBook 8 G2a
> 
> Without these entries the codec gets no fixup, leaving speaker and
> headphone output silent and the mute/mic-mute LEDs unconfigured on
> these models. The quirks have been verified on hardware.
> 
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Applied to for-next branch now.  Thanks.


Takashi

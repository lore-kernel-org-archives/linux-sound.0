Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330703;
	b=kvM+FY1J+8rkspeSZwRXAi9m/IunXA27btQpJJu8GyoTrLx92G9uoRFM2Ey687iTxezb
	 bykrzqs+y8dLSuoRbKeTRWPFuwGuQbQH91hGZtMy442gV82Kty2++4S6PN20qsbg/ELqc
	 G4AYI5Hev+7hh8VJvBcRclYp22izCoHHHAAP8viW2iIg5/m++IuuammZh3PIZGGtPDfcP
	 wNuZxwQqT6j42FHR34U3hJ2FuYLBaba6z3y+f6rfShsj/zzC2hsQDHyvV+0XqhafrIs4x
	 5n3bFOpWV9EdYy7F1kJ/0y/dQSYtsBbsrDa40Jek3B3SHczVzJhKQTUiBFv8ZUcOceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330703;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=QaucIz3QFx7f0lY2zLl2q0D5kdzA65UQSDG+IEdehfg=;
	b=RZE71QUO6hKmM+eOn9TkYCjeZzsKHiIZFoahl1/TgaUVSuaLe6/pg5uMQJ/kUW2WNU0C
	 OJqKg6OlTP7fB4hoCGq5iVmXo8hXH2uvXiBgILLs4yUwVQkAugctncR6tUZ+2TTZklTOo
	 x620bCxfBm+MNdhRVnnsgI6HMzentp3NI2Y1Zl7UN9ND8xI/tt9ze0+IAP9SZ21fbNoAO
	 7BBKuLVWcI6Q0GerHynZjEeuEZV/uuLb/dQ+sXm1+OY+mJ0bhooNtxWuZafRZP56q62gh
	 ivuH0zI2AoDOtGHq7s5vPWnF3+5JcLK+LMze7kivHdr03U/qbm2E+54OiIuTKG6h22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=POJe5UwH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B33OQ58q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=POJe5UwH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B33OQ58q;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA31606A32E;
	Tue, 15 Dec 2026 10:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA31606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=POJe5UwH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B33OQ58q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=POJe5UwH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B33OQ58q
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3DA6E1F7DA;
	Tue, 15 Dec 2026 10:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797330701; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QaucIz3QFx7f0lY2zLl2q0D5kdzA65UQSDG+IEdehfg=;
	b=POJe5UwHe+4ncrcT7Y0NHquZI5e9doA1A+pEX2XaDrPsljrv7F4/bEXaEPeE7Gr8E+5U2v
	6VLNtqLZHdVUhKYPZECkm2B7bjgrEdinmrz/6DfR5HdtRiDtSVvTuYfakz77AnLHhZ9uCE
	AV0LBa5wxBSsO9x8zfkhTIeZP170/Nw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797330701;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QaucIz3QFx7f0lY2zLl2q0D5kdzA65UQSDG+IEdehfg=;
	b=B33OQ58qSNWf9Hlo+ab2d4aYleJTI2LXEdTI6rEIfwfyrYXjtY5T4jrhMfleTW/OeLsVua
	7B8ot+PqCWbJGpCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=POJe5UwH;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=B33OQ58q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797330701; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QaucIz3QFx7f0lY2zLl2q0D5kdzA65UQSDG+IEdehfg=;
	b=POJe5UwHe+4ncrcT7Y0NHquZI5e9doA1A+pEX2XaDrPsljrv7F4/bEXaEPeE7Gr8E+5U2v
	6VLNtqLZHdVUhKYPZECkm2B7bjgrEdinmrz/6DfR5HdtRiDtSVvTuYfakz77AnLHhZ9uCE
	AV0LBa5wxBSsO9x8zfkhTIeZP170/Nw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797330701;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QaucIz3QFx7f0lY2zLl2q0D5kdzA65UQSDG+IEdehfg=;
	b=B33OQ58qSNWf9Hlo+ab2d4aYleJTI2LXEdTI6rEIfwfyrYXjtY5T4jrhMfleTW/OeLsVua
	7B8ot+PqCWbJGpCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C85D11344F;
	Tue, 15 Dec 2026 10:31:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id awq/LgwXIWvvZgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 10:31:40 +0000
Date: Tue, 15 Dec 2026 11:31:40 +0100
Message-ID: <87bj6m4yyb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ai Chao <aichao@kylinos.cn>
Cc: perex@perex.cz,
	tiwai@suse.com,
	zhangheng@kylinos.cn,
	dnaim@cachyos.org,
	damien.dagorn29@gmail.com,
	kailang@realtek.com,
	habilerenturker@hotmail.com,
	sean@starlabs.systems,
	songxiebing@kylinos.cn,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42
In-Reply-To: <20261215100839.1332110-1-aichao@kylinos.cn>
References: <20261215100839.1332110-1-aichao@kylinos.cn>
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
X-Rspamd-Queue-Id: 3DA6E1F7DA
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,hotmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,kylinos.cn,cachyos.org,gmail.com,realtek.com,hotmail.com,starlabs.systems,vger.kernel.org];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -11.01

On Tue, 15 Dec 2026 11:08:39 +0100,
Ai Chao wrote:
> @@ -8833,11 +8832,16 @@ static const struct snd_hda_pin_quirk alc269_pin_fixup_tbl[] = {
>  		{0x1a, 0x90a70130},
>  		{0x1b, 0x90170110},
>  		{0x21, 0x03211020}),
> -       SND_HDA_PIN_QUIRK(0x10ec0256, 0x103c, "HP", ALC256_FIXUP_HP_HEADSET_MIC,
> +	SND_HDA_PIN_QUIRK(0x10ec0256, 0x103c, "HP", ALC256_FIXUP_HP_HEADSET_MIC,
>  		{0x14, 0x90170110},
>  		{0x19, 0x02a11020},
>  		{0x21, 0x0221101f}),
> -       SND_HDA_PIN_QUIRK(0x10ec0274, 0x103c, "HP", ALC274_FIXUP_HP_HEADSET_MIC,
> +	SND_HDA_PIN_QUIRK(0x10ec0269, 0x10ec, "Haier Boyue G42", ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE,
> +		{0x12, 0x90a60140},
> +		{0x14, 0x90170120},
> +		{0x15, 0x04211010},
> +		{0x18, 0x04a11030}),
> +	SND_HDA_PIN_QUIRK(0x10ec0274, 0x103c, "HP", ALC274_FIXUP_HP_HEADSET_MIC,
>  		{0x17, 0x90170110},
>  		{0x19, 0x03a11030},
>  		{0x21, 0x03211020}),

This contains unrelated fixes for spaces/tabs.  If you have to take
it, please split it as a preliminary fix or a post-fix.


thanks,

Takashi

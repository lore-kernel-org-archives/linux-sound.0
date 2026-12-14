Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243154;
	b=vn3jp5yaNN3ug6gKofJkMKoUSdRz4XX2IHELEvkykZByzROdHSvwFH0/lu/YA4sX0Gow
	 +k8k3pFeGhRbIRMJbwYkGi415jpSFrmWMuZQ8vG8KbVWWOFZxIoegxAakU4W7kD75Wnsl
	 PvePfc0b4scT2Nwb/FHbeGlq/0QiusJbEiq89kK34JYXRRtRt20OTzM+um6kfzIeoKLrq
	 UQveB9ydRq16NWx+QQwLmjpjX8m2uV9Qoq5pkfDt0XsgOsAfdQ0wlGMQRI/4MQBAMUg1P
	 glbqa+AQo3y2MrXHtlypayD9fbeFyo6iEkjt0N8STcA1bcK4G+UHNPbyLOszPeqUF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243154;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=rISePDjg3DTMoo6Fqze0dJe7QwH1trK+ZZlgWart0D0=;
	b=fbRk/l5Y0oqWMjpCjakQ0v50skRbyJ0eABMXqBjYMkbHFKQ+4HgkVFHqlRQ+jG6E4IFU
	 xBvdzSZW6fU+ZPp66FNmqf+5VLwHREBwvOFbRDj+2/xtWvs0DTysgHgLDsbvxkHHe5oKL
	 kVDIm4/j7opt4BplTpap1Hzf4Y6Z3Iyv8ywfDUpJPat9LFxl/rF3D2gYpyl1E6zTsmhNC
	 4akMB3Gsl0cAxasihHqC1xs41WCRUS5SxEDpog0V/9XjbQ6gjKusfNekhxQAwiqSEcoBD
	 euSx9AKtkrP5SnMEKl7ogMZzJQ9xQs7BFj9O9ZttuqZzYpJElbErVY7aI4XrxYcAMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="VYPso//R";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RMDnM9Fn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C3BP3fqU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JiEjt+F6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB7E606A329;
	Mon, 14 Dec 2026 10:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VYPso//R;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RMDnM9Fn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C3BP3fqU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JiEjt+F6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CD940201A1;
	Mon, 14 Dec 2026 10:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243152; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rISePDjg3DTMoo6Fqze0dJe7QwH1trK+ZZlgWart0D0=;
	b=VYPso//R6iS974VzRQA+c8/GRoW64pNqj4HdRIgQdfLv4y08hK4/bMUq7OodH1dgeKuflH
	cgNXkoDIXXwl4pJCLeyadQlsKQCfnVOtiMYfuI1J6+vhp4kW+9p6HCTElO8mGupWBoshZT
	geqUzCJSbC0uOMBSLYlJLWUF7cDE87w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243152;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rISePDjg3DTMoo6Fqze0dJe7QwH1trK+ZZlgWart0D0=;
	b=RMDnM9Fni7XfYH52nhjOhc3p7mCl8wM0hrllp6+HL0ef9d+UYuMWJcZYmFYhqBYZzKsLGQ
	VjoOKqnuqKDD3HDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rISePDjg3DTMoo6Fqze0dJe7QwH1trK+ZZlgWart0D0=;
	b=C3BP3fqUZHpzRmDGMHSxe7oxD1KCepRKyQX5JDpNHQiUtF+PvOoEfgiQkcUExoW3w2gUzz
	MGFYYLgHs465N5ZeW/k7d3njgN1G2wRQ1N0R5pAxZ07TwmTsJutp5elXURpfKI4otpPSNO
	K/EZtt3rW+iNn23fNoUgDwLJOpzxpnU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rISePDjg3DTMoo6Fqze0dJe7QwH1trK+ZZlgWart0D0=;
	b=JiEjt+F6mp4NJ6h5dbAtPYAM2+rEydMx5LCTWA8ExBwRZu/vJHtX9sPKPdVH48ZrLwc2b/
	HcnqJk/QjZsTSaCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 89C721344F;
	Mon, 14 Dec 2026 10:12:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZNhEGA7BH2vQFAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:12:30 +0000
Date: Mon, 14 Dec 2026 11:12:29 +0100
Message-ID: <87se005fxu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: hdmi: Protect channel-map put against runtime detach
In-Reply-To: <20261211125217.14049-1-joasantonio108@gmail.com>
References: <20261211125217.14049-1-joasantonio108@gmail.com>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri, 11 Dec 2026 13:52:17 +0100,
Joas Antonio dos Santos wrote:
> 
> hdmi_chmap_ctl_put() checks substream->runtime and then reloads it to
> read the stream state.  Final PCM close clears and frees the runtime
> under pcm->open_mutex, while the control callback holds only
> controls_rwsem:
> 
>   Control PUT                         Final PCM close
>   -----------                         ---------------
>   snd_ctl_elem_write()
>     down_read(controls_rwsem)
>     hdmi_chmap_ctl_put()
>       check substream->runtime
>                                       lock(pcm->open_mutex)
>                                       snd_pcm_release_substream()
>                                         snd_pcm_detach_substream()
>                                           substream->runtime = NULL
>                                           kfree(runtime)
>                                       unlock(pcm->open_mutex)
>       substream->runtime->state
>         NULL or freed-pointer access
>     up_read(controls_rwsem)
> 
> Commit bb4834d5242c ("ALSA: pcm: Protect channel-map reads against
> runtime detach") fixed this for the generic pcm_chmap_ctl_get(), but the
> HDMI codecs replace the put callback of the same control with
> hdmi_chmap_ctl_put(), which has the same pattern and was not converted.
> 
> Copy the stream state under open_mutex, as the generic get does.  Use
> trylock with -EBUSY for the same reason: snd_pcm_dev_disconnect() takes
> open_mutex before removing controls under controls_rwsem.
> 
> Fixes: d45e6889ee69 ("ALSA: hda - Provide the proper channel mapping for generic HDMI driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>

Applied to for-next branch now.
If you have a further fix (e.g. suggestion from Sashiko), please
submit an incremental fix.


thanks,

Takashi

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319224;
	b=LTJUTvX8131baaELN2yPFzT7P/RElFt+6P0M8v3gvEXmH1B1ca7Mj4TQZo46fm/9GNpB
	 BXZfg6SbzlfvAvIav0KzZHM0yUpud2gKnJOUe9x1kGmIa+CPhuu+GXXNBVhSFhsV9lkBZ
	 qlEI4iUpWEHNk1KvLV6b5VCGEwEmYKm1aZoq78doxbOIS6kS4cQ7a35GOksnQcGudNRa1
	 GHEZE6FmDfM+p+SfA2zKwq79vhy/aQnZad0EjDUMuYL3eAj3jqtkWcSonb1Da+CyxesV3
	 OklqX/t6RvIX3XiJeueAG0tAksdRuMLbCSpUAAYDuIz47iuu8VEnvk0Fp8lCQp9qXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319224;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=e2MLfpPBX5izyR5D+qn3rum7eTlaJbOcHXwFSrsjFcE=;
	b=dtwzbb1UOzRPQwRX5IoskFYh2sJkzlc0coTlqV0al6xNljf9z+NKkNhoMDYrhFQbrDf2
	 0MIEBEElmuQzemYVIR9xZsFZAZLOA1TgQK9hcoDj2vrgoN7vKkml6ETfANh7O2pM61jfD
	 JO1hY/FkLizyuOuQ6+nIliEDuEeWrGbdcZ8aj6EVSWsHrZPviie806/eP1mJaiK2CeX+5
	 HZdHgTy7NOIGyfJAX8wLPrdc7FHVS+ERGjGTjuE5FEN6T+31fpwLQUsdDaefq1aKphbUd
	 cxsr6+gW1YG8FXIBae/I9ByX/lcBwdW/CypTVNP2q0PN7wr6SZ2BRBHcfJm/HdQ83yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DOQy2gzV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/DUASO9Y";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PuCO67Cb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kwIVrfUP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C3B606A686;
	Thu,  3 Dec 2026 17:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C3B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DOQy2gzV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/DUASO9Y;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PuCO67Cb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kwIVrfUP
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AFEED22CB6;
	Thu,  3 Dec 2026 17:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796319222; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e2MLfpPBX5izyR5D+qn3rum7eTlaJbOcHXwFSrsjFcE=;
	b=DOQy2gzVvi5uRKrveUUpfBcv10HBElCZ/ABkkKZSczQDTDArm6qgPgLr/ZCr2zh0UU37np
	pEir3R6KPbjqeFzYY2/3oUydyhVh+TuNDb2K28u6HaH8H9RIjsdMnHPHJIZkHYJyK8c8lc
	2VaZT4iyoMWHI2DUdiCaWfTETLXftD4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796319222;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e2MLfpPBX5izyR5D+qn3rum7eTlaJbOcHXwFSrsjFcE=;
	b=/DUASO9Ym97LOVUVHDLSY/1hixPyYHQZfg3ta0QC8aKNLpf5Er8Y99RImDaDxesA/HQofk
	9yd/iiIS7tgMcMCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=PuCO67Cb;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=kwIVrfUP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796319220; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e2MLfpPBX5izyR5D+qn3rum7eTlaJbOcHXwFSrsjFcE=;
	b=PuCO67CbL2WJB5Mmx7w9n+yi62vRVd7YYAtnGHUctfdzJwuWUTQk815DRKwQodenYoymz4
	cVBFcLeM3iH5efuaOjONZHsrpTQizrGUSh3RgXkpKA+a1q88jCaJOOKCnJlH5EwmUdjubd
	g6MX04nyCePikRykRbo/hmWtHkKeZbs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796319220;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e2MLfpPBX5izyR5D+qn3rum7eTlaJbOcHXwFSrsjFcE=;
	b=kwIVrfUPFYxNfWtvoHzcg0arhoF0gkLClJWgJKM9EXO98AWBClRwYkPVv4ukyRiSdp+alP
	1NAyTUx9XfKHhzBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5BEA6134F6;
	Thu,  3 Dec 2026 17:33:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id sGUyDPSnEWsDXwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 17:33:40 +0000
Date: Thu, 03 Dec 2026 18:33:39 +0100
Message-ID: <87zeumtgjw.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
In-Reply-To: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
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
X-Rspamd-Queue-Id: AFEED22CB6
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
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
	FREEMAIL_CC(0.00)[perex.cz,suse.de,gmail.com,kernel.org,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Thu, 03 Dec 2026 18:04:59 +0100,
Sreeraj S Kurup wrote:
> 
> Hi,
> 
> This series improves error handling in the HDA codec command and read
> APIs.
> 
> Currently, snd_hdac_make_cmd() returns an unsigned int and uses -1 to
> indicate an invalid command. Since -1 is converted to 0xffffffff,
> which can also represent a valid encoded HDA command, callers cannot
> reliably distinguish an error from a valid command.
> 
> This series changes snd_hdac_make_cmd() to return an integer status
> and provide the encoded command through an output parameter. It also
> updates snd_hdac_codec_read() to return an integer status and provide
> the codec response through an output parameter.
> 
> The affected callers in the HDA core and ASoC HDMI codec driver are
> updated to use the new API and handle errors appropriately.
> 
> Patch overview:
> 
> 1. ALSA: hda: core: Fix command creation error handling
> 2. ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
> 3. ASoC: codecs: hdac_hdmi: Update codec read API callers
> 
> Patches 2 and 3 depend on the API changes introduced in patch 1.

You can't do it in that way.  Each patch (commit) must not break
builds.


Takashi

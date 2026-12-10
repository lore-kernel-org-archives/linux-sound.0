Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893172;
	b=1P4wqo1qnqNnlcVz6kh9klBupPKea5SHlgX6T7jSNxYNoypC09rrNqepZFJFPdqSdtQH
	 V0k+Xi9waOV88L4V9/pw0y5IUZgxB0hVNpTCezyWhoVG036NUypZCfrBROm+KZjlmG1C6
	 SQKsC2QmsrV4ryneAKil63TPCemQevrTwNV75EkSX+TsiMgBi3wXzuPeyovDWoOSkptGf
	 PMhLH4Ru3Oty/NYcSm8z5aQRfE7H80bI9Qtawle0XrOgkSBIuWVJMcaT7ZErxpSdQa9K6
	 0YNA633Qwxc3C3UkAu6jDvZqRU+lCB4fbGfavnFHTrkOQYYpggicL+ned99C9J7qQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893172;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=67FGSJv5jc5zSNWM4DHioDGlU3XgsHcv7DKlvxP2Oik=;
	b=18KsFy30KTQLnIzTIMLp0grE4EG1mmG1LxGGR1BbqJy5B5tLvchd0gYs2VaqBlSzyzHE
	 VN09UFfngxqhp/waYZeFKsbSB9aQ/gD1SmxruqJF68i/T3r3Epb8WV9RtPOXTBWQINfiI
	 yBhnjXSht6lB6p4sGRlGS5NH5nIUCV6MvoKs5NS94Ka+eUWrH7l5Z8zpctMxi6L7RkrGB
	 cg8JSwornQuK4KrLqeHcuc784UdLbMixaG5hQCD8Iio8mr3h+8YqmuKCryNd0L5GD7q+f
	 tGxsPs035QdIBLy+4J1DDIZEWOd4Ed05GrqadXcetXuMH2OK5XDODhUIRmtcR9+SKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OomdykWp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M599vIPe;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OomdykWp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M599vIPe;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F89606A6A7;
	Thu, 10 Dec 2026 08:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F89606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OomdykWp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M599vIPe;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OomdykWp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M599vIPe
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5D5A31F750;
	Thu, 10 Dec 2026 08:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796893169; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=67FGSJv5jc5zSNWM4DHioDGlU3XgsHcv7DKlvxP2Oik=;
	b=OomdykWpGem9qgrPwH4SYO9ZUfVhRYq7QZ/VIhcZv86fVn1fJdPQ2fm54FlW0gKFldpQUt
	G4sy7DwfhrlsLCcUf9X3HDbqx88Gap2xIOtOglNW5faBCCnBJlanBOZWJGsTsrRKwu9DCs
	RXWacjdkmhLsyDy09vBOlRFUNcZXL3E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796893169;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=67FGSJv5jc5zSNWM4DHioDGlU3XgsHcv7DKlvxP2Oik=;
	b=M599vIPe7/nauWfHcxpy+XQ84StdVxGFKCxkxNal5Ub2zsXDkJAi/ls7jWzU6rWoh9eVNw
	8j047kN2eeRnMlBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=OomdykWp;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=M599vIPe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796893169; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=67FGSJv5jc5zSNWM4DHioDGlU3XgsHcv7DKlvxP2Oik=;
	b=OomdykWpGem9qgrPwH4SYO9ZUfVhRYq7QZ/VIhcZv86fVn1fJdPQ2fm54FlW0gKFldpQUt
	G4sy7DwfhrlsLCcUf9X3HDbqx88Gap2xIOtOglNW5faBCCnBJlanBOZWJGsTsrRKwu9DCs
	RXWacjdkmhLsyDy09vBOlRFUNcZXL3E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796893169;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=67FGSJv5jc5zSNWM4DHioDGlU3XgsHcv7DKlvxP2Oik=;
	b=M599vIPe7/nauWfHcxpy+XQ84StdVxGFKCxkxNal5Ub2zsXDkJAi/ls7jWzU6rWoh9eVNw
	8j047kN2eeRnMlBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 09D3A132DD;
	Thu, 10 Dec 2026 08:59:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xgfRNPBpGmvgBQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:59:29 +0000
Date: Thu, 10 Dec 2026 09:59:28 +0100
Message-ID: <87se058qa7.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering and skip blocked jacks on poll
In-Reply-To: <20261209143431.19529-2-fourdollars@debian.org>
References: <20261209143431.19529-1-fourdollars@debian.org>
	<20261209143431.19529-2-fourdollars@debian.org>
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
X-Rspamd-Queue-Id: 5D5A31F750
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 09 Dec 2026 15:34:29 +0100,
Shih-Yuan Lee wrote:
> 
> Fix three core HD-audio codec teardown and jack-polling races:
> 
> 1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
>    before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable().
>    Because __device_release_driver() drops its runtime PM reference before
>    invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() ->
>    driver->ops->suspend() concurrently with or after ->remove() frees
>    codec->spec, causing a use-after-free.  Pin runtime PM active with
>    pm_runtime_get_sync() across ->remove() and
>    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
>    case resuming re-armed it), then drop the reference with
>    pm_runtime_put_noidle() once runtime PM is disabled.

This is OK, but if we do, the coverage of the runtime PM could be
widen.

> 2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs before
>    driver->ops->remove(), unregistering jack->input_dev while codec-private
>    delayed jack detection work (canceled in ->remove()) may still call
>    snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
>    driver->ops->remove().

This looks like a wrong fix.  Conceptually, disconnecting before the
remove is the right procedure.  The problem is rather the core jack
layer calls input_unregister_device() that also releases the
resources.

I guess this should be changed in the core side.  e.g. take the
refcount before calling input_unregister_device(), then
input_put_device() at the device free callback for the jack.

> 3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip jack
>    entries with block_report set so software-managed or transitional jacks
>    are not overwritten with hardware pin sense during jackpoll_ms ticks or
>    resume.

This has nothing to do with the above two?  Better split.
Overall, there is no reason to mix all those in a single patch at all.


thanks,

Takashi

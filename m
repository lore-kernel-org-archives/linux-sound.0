Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555245;
	b=FlkxsN+IeCjLp2AFcSSfB2AenOCsb3vTNBpmi86NYFl61Ul0EEV2+F2ku82aZwxLRXBM
	 RPtATVruBWfelVESq5sRS0RrkA4/GX6319gglQ9+qXn5+l8FPO/R3WHp+Rzn905AeR+bQ
	 0wmxh6FEfJlpoeaeReQSnj6l/eo36tNsgJwmOpIjM1yQDJg4/B80NRhGvsW2XeeCJDSM9
	 2ITPCojRLAkPkL/Qbs132W/+Jux6uPC3LTUZC93NY3Gxzoht/zisHHHtg3zY1C7YRbDYV
	 cPxNkhOR5LO9DT9ePIXgmHdjHic5UETkoqqS2bQUtylx9gDHtHXkpmVC62qdegFsYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555245;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=qDCklwEdQ2GprmeULBb5NRm32RvSUE2xU3EVqzqtv/M=;
	b=X23iooaIxOE3ynb5QyabQWNlJ8yhN63L0le6wtrqNh73s8IKgCO6LPSGywCeklvQDyow
	 YzTY6yPGMkGKxAwrO6VGAU4Kum42R2wSugKsC79uQQZJgaSJo8SrWs7OG8PGUH96ZGiCl
	 HJ1IvomHy/6oQT4xj6GZC8z5SwJREEYZo4z3c+UElFNrNz4IRQIWXCrUGoC7ffLbZZxgM
	 irlYFbbQno1z/IY5K96VaQkyUtsnSFCRgRfP6EHwH0nICT/ZhOwdSx9KmwytVF7tbugFq
	 odqGc4xkv2xZDQDyc568KeXHMos1eFc9mGsZUxypAw57dh0c47l2PlkLsFyWHBCeIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sj6g8Th3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TGXglZ+z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iQZ2hSFq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UKICtLzA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAC9606A699;
	Sun,  6 Dec 2026 11:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CAC9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sj6g8Th3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TGXglZ+z;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iQZ2hSFq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UKICtLzA
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A2F2137572;
	Sun,  6 Dec 2026 11:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555243; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qDCklwEdQ2GprmeULBb5NRm32RvSUE2xU3EVqzqtv/M=;
	b=sj6g8Th3J09XHMwFUpi8zDM9Fgc3CS2ZBLLTDfsHqHLi05mWKOo3QYwTAiNk77JYqJwjLa
	8Uh1CiHJiNGRVMY1CGk0Fgd5iV+AcqMlT9ZwA4y7MXwHPudXdiJSQQ8hyeg9L393hxYfch
	79Ui7BEo11wTq/yd4N06w4+8ZBK+KGM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555243;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qDCklwEdQ2GprmeULBb5NRm32RvSUE2xU3EVqzqtv/M=;
	b=TGXglZ+zWP+491l1PtO32MUPvwupUVTISDvlT4d5QzAgT0vhtG5Uoeyd5tswZOHhg89MKk
	1aSJpqV30YtcjYDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555242; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qDCklwEdQ2GprmeULBb5NRm32RvSUE2xU3EVqzqtv/M=;
	b=iQZ2hSFqr9CiUubjUuTCRDUPbQjhXcXZeZsPsn9m5yLzhqM+q86bxxTmhu2EHAH22/10H4
	NSVspcEP/2pHkaCvF01plCTw3YI+rDkLs5mo5CeTakymU9OGkXJHPTOqUuT/nQDT0vYP50
	x/AesHSIi7PTX++vn9e6JOP0lkQ0NmU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555242;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qDCklwEdQ2GprmeULBb5NRm32RvSUE2xU3EVqzqtv/M=;
	b=UKICtLzA+2WxKxmvIr8ad957+swjQm3VrmkZ74xBlshx5m2Ujn/4I0+tqO02zquzo9ZVcP
	D63DtLRZZxWfiDAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 23D3C1352B;
	Sun,  6 Dec 2026 11:07:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8CrfOelBFWsDfQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:07:22 +0000
Date: Sun, 06 Dec 2026 12:07:21 +0100
Message-ID: <87cxresm52.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Daniel Mack <zonque@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] ALSA: caiaq: Serialize audio stream start and stop
In-Reply-To: <20261205171946.8410-1-25031212351@stu.xidian.edu.cn>
References: <20261205171946.8410-1-25031212351@stu.xidian.edu.cn>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,suse.de,perex.cz,vger.kernel.org,xidian.edu.cn];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 05 Dec 2026 18:19:46 +0100,
YuanZhe Liu wrote:
> 
> The caiaq PCM driver shares a single "streaming" flag and one set of
> isochronous URBs among all substreams, but stream_start() and
> stream_stop() are not serialized.  The PCM core allows prepare() to run
> concurrently for the playback and capture substreams, and close() may
> run concurrently as well.
> 
> stream_stop() clears cdev->streaming before it kills the URBs.  A
> concurrent prepare() then sees streaming == 0 and starts submitting the
> same URBs while they are still active or being killed.  This triggers
> "URB ... submitted while active" in usb_submit_urb() and returns
> -EBUSY, or -EPERM when the URB is being killed.
> 
> In addition, when stream_start() fails part-way, it only clears the
> flag and leaves the already submitted URBs active.  The following
> stream_stop() becomes a no-op, and the next prepare() resubmits the
> still-active URBs, hitting the same warning.
> 
> Serialize the stream state machine with a mutex and stop the stream
> when a submit fails, following the same pattern as the usb6fire
> driver.
> 
> Fixes: 523f1dce3743 ("[ALSA] Add Native Instrument usb audio device support")
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

Applied to for-next branch.  Thanks.


Takashi

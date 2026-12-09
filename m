Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804718;
	b=czLT95Lpm9lAPTv+Ncp1Fcuq6BzazRcPyWSGr64o1ICiXDEYPMgnCcg+UO9ETHA/703A
	 0b1LD5VrVO5qvt+1mjg5+0MdpmnIGQANHosfraAg8CBdH0v3SwHuImUuqhyQWSpzAaWvY
	 14B50D5ErrWPFZT5rawBzEap4SI83Jj+dXo2ftf8hgF1fRq8VUZz3KfMB9agAu+TBsfRo
	 22WWNlUQVzvrq41vvt9oGYy/ZuDdFVU88l+w+T2BJG20GF65hGZ9Bzh+U7V62GLHhrmd7
	 KhygBS2T/EPRZGEgmOAyXyFrsu46WsH47Ag6/DwPRK+6uYFaIvfwS4+4NUx/5boKTwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804718;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=3SSyv4zIC2/JKgPGHmrIsZ1jE9QSupwy4+GE+vFz+68=;
	b=gs075JHmmIJJ+SjDdld1xbkCUqarJLNBc4Qwk2WUJU3SFnA2lx00IRXE2VpZ48XOEZ2M
	 OUo8mhHVfj+53CV+23/uH5ZhqS0TXiCoFw3TFSdzCQwcmhsDKbl4gB3Cg62GknIeyGiin
	 Qy04nmKMbBxH26gKRdqvi76XYD1t4wLAL3WHRupfy2fUuSTK0phKM6f0amePVKzd1n+mg
	 fHCKH/Dfg+/OMpI5xxNYykvA3BWEUNsKZuxzfg7tSiI6f6iXRIA83neUfa+DPEZRqahxZ
	 kb2fjEKiJK2idwpNQAPoW1AczJy8aCzfD6mBlQrUNSL12+2z6gEdr9iGYvso0ALkl6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KAJcKNCv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AznNVP75;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Ouxt6A/W";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q1hTETBr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC0C606A32D;
	Wed,  9 Dec 2026 08:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KAJcKNCv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AznNVP75;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ouxt6A/W;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q1hTETBr
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 54BCE226B7;
	Wed,  9 Dec 2026 08:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804716; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3SSyv4zIC2/JKgPGHmrIsZ1jE9QSupwy4+GE+vFz+68=;
	b=KAJcKNCvaZtN4FxnjkE0lFxzXAGaeyRTclbh7VG+0JIHnY1DfA6V0Y94pxg++UdtyVKfex
	iS7VDBV/JiSv6dJ03KqUh6a1PiyFQ0O1SeP1Jf8LJkuxtIcaQemyW5hKDLKE09KYEiYohn
	BHKWDnten5RBdeuNwiaAlcn+EYrZhvk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804716;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3SSyv4zIC2/JKgPGHmrIsZ1jE9QSupwy4+GE+vFz+68=;
	b=AznNVP7550fLLu2vMF/QnpmzcFxlOEhG2lQDTEQn2NNQttgaW2GW7bI4WPx43HlmR19oHO
	a+BwteiGR6k0RiBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Ouxt6A/W";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=q1hTETBr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804715; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3SSyv4zIC2/JKgPGHmrIsZ1jE9QSupwy4+GE+vFz+68=;
	b=Ouxt6A/WRs7fOit3gOjMGjBwOa5SOIUmpCL+htI3yf6+6rW+oX6TmKu0iwmuSf7dJlkgAi
	2CjjNqeHeFPtsMhb1Y5Ol7bhfp7R7Ute0ky5sCBVFejNvLPJpBp9VG/9wZhKZS2LB9m7sy
	2WXxXATRMdNhxuP0Kfiwv4iJcEVfQno=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804715;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3SSyv4zIC2/JKgPGHmrIsZ1jE9QSupwy4+GE+vFz+68=;
	b=q1hTETBrp2/RzDoGnrWOh25HH4//RTeyIg4RMsCyiCywH7Mha4/qFb58l3kIgw1Z3spREJ
	UPyWrEizcASts5BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 096EC134AB;
	Wed,  9 Dec 2026 08:25:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id f6PBM2oQGWsdDgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:25:15 +0000
Date: Wed, 09 Dec 2026 09:25:14 +0100
Message-ID: <87qzfqc13p.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ziheng Wei <zihengw03@163.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: do not clear urb->transfer_flags after usb_submit_urb()
In-Reply-To: <20261208132735.2151721-1-zihengw03@163.com>
References: <20261208132735.2151721-1-zihengw03@163.com>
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
X-Rspamd-Queue-Id: 54BCE226B7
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[163.com];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Tue, 08 Dec 2026 14:27:35 +0100,
Ziheng Wei wrote:
> 
> Both usx2y_usbpcm_urbs_start() and usx2y_urbs_start() overwrite
> urb->transfer_flags with 0 after usb_submit_urb() has succeeded.
> 
> Once an URB is submitted, it is owned by the USB core and HCD until its
> completion handler runs. During submission, usb_submit_urb() sets internal
> flags such as URB_DIR_IN and URB_DMA_MAP_* in urb->transfer_flags.
> Clearing urb->transfer_flags while the URB is in flight races with
> completion and can prevent usb_hcd_unmap_urb_for_dma() from properly
> unmapping the transfer buffer.
> 
> Neither usx2yhwdeppcm.c nor usbusx2yaudio.c sets any driver-owned flags in
> urb->transfer_flags, and the USB core manages its own internal flags across
> submissions, so simply remove both post-submission assignments.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Applied to for-next branch.  Thanks.


Takashi

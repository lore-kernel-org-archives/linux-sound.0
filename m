Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201813;
	b=Q6IlMqv0VcSpEbWGsjeCsAKOxPB57ABtJ5cSy45ffA0vQOBOmZWLam8bwsJPvDAIOriK
	 kkfT2Jw41ezkitXjBx36c9zVWl25GBvIom/WdLKMbswpW4Wdxn9nZE+2YbrewEcd4Z+4v
	 /d1CF/q8sIwErDX2UBmp8XeTunUiTFQ9rG86YoAwzPZ97PtB+GhNyCHUSuIIK0DSNti26
	 QWniw+2pPd68BfYaywm5JgqCB5ifaTfjxlQ4kM6PPF75jdKDwDyr6djv8jv229WFRHktw
	 P4ZYr2E0dKoHdRYQHktZHA08QePPC8aDZCKViJ/KlsNlbK6Ln8On1W/f+zM+S3xy8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201813;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=z5hMgQ2VcgGfRWA5RF78aAoWhDvhOp7WMySjBpUTvqk=;
	b=GUBW41sftNlJ05FJExrkGdQvZYgSyaYKEVk4mn2dhg0CfCMMSKS7tK/QfxILAXIQPB39
	 fLp3LmPrU5ESv9AIOAlA0XjWHoiHj8aSOIr7KLbizQj3l2nfA09WmCC209Vd5SfN+kqRd
	 1Qdqkb+iDEVTGgCF8szVnMrmRavWOpUM0eWFpvdcoDRgPlgWUe1x1sAJ3rrgxk+dhQsZS
	 biHHdn05rb3hHqnWeBkdychaDiJuclAGBjYdgWGSuI9OT2BZDmrxUJWLSEExUD8R7K3yB
	 dOe1i7KRWiO2yKF5aBmZGRyZGAR2QCIcC5uujJrkB+2iuexBkzMT0657zMKEbtTTbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Di0kudC1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=x26hX+Xa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Di0kudC1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=x26hX+Xa;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC72D606A32F;
	Wed,  2 Dec 2026 08:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC72D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Di0kudC1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=x26hX+Xa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Di0kudC1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=x26hX+Xa
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 15F621FB64;
	Wed,  2 Dec 2026 08:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z5hMgQ2VcgGfRWA5RF78aAoWhDvhOp7WMySjBpUTvqk=;
	b=Di0kudC1c14jfCgiALe1uo4ouoQe7A5uIv5vClVT7P0489gU9BS0ooQ07+zwFH9tHfXTbz
	gLm2beBhW57rCvLRX5P7qv/A1AHuErhzI7MDM5URfwmnOzYdHtmPiXVt6HC5TIJWBlx1Ft
	SjjCP6lvtPlCPMBUhmLQX9Jum3BfS3o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z5hMgQ2VcgGfRWA5RF78aAoWhDvhOp7WMySjBpUTvqk=;
	b=x26hX+Xas5wjXhtPJujd8iKe2JBhg8dpshGQQCTDYPkbUbbdyaNBZu7JIoIGFADK8B1oZP
	4jXRnBvWJXIKoICA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z5hMgQ2VcgGfRWA5RF78aAoWhDvhOp7WMySjBpUTvqk=;
	b=Di0kudC1c14jfCgiALe1uo4ouoQe7A5uIv5vClVT7P0489gU9BS0ooQ07+zwFH9tHfXTbz
	gLm2beBhW57rCvLRX5P7qv/A1AHuErhzI7MDM5URfwmnOzYdHtmPiXVt6HC5TIJWBlx1Ft
	SjjCP6lvtPlCPMBUhmLQX9Jum3BfS3o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z5hMgQ2VcgGfRWA5RF78aAoWhDvhOp7WMySjBpUTvqk=;
	b=x26hX+Xas5wjXhtPJujd8iKe2JBhg8dpshGQQCTDYPkbUbbdyaNBZu7JIoIGFADK8B1oZP
	4jXRnBvWJXIKoICA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BF9C713505;
	Wed,  2 Dec 2026 08:56:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id j6NjJFLdD2s+CwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:56:50 +0000
Date: Wed, 02 Dec 2026 09:56:50 +0100
Message-ID: <87ik1cxdpp.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: core: serialize card->devices operations with a re-entrant devices lock
In-Reply-To: <20261202100602.1-1-xuhx@hust.edu.cn>
References: <20261202100602.1-1-xuhx@hust.edu.cn>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[hust.edu.cn:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 02 Dec 2026 03:06:02 +0100,
Hanxiang Xu wrote:
> 
> The card->devices list is manipulated with no serialization:
> snd_device_free() does list_del() and kfree(dev) while
> snd_device_disconnect_all() walks the list dereferencing every entry,
> so an independently removable sub-driver racing a card disconnect makes
> the walker read freed memory or advance through LIST_POISON2 and Oops.
> 
> Add a devices_mutex to struct snd_card and take it in
> snd_device_new()/snd_device_free()/snd_device_disconnect()/
> snd_device_register()/snd_device_register_all()/
> snd_device_disconnect_all()/snd_device_free_all().  The lock tracks its
> owner so the legitimate re-entrancy keeps working: disconnect callbacks
> run under the lock and may themselves call snd_device_free() for
> sibling devices (the sequencer sub-driver remove path).
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

This change conflicts with your other patch?
Manage your own patches better at first.


Takashi

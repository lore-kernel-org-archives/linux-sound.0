Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201888;
	b=Llf+an+Hb9EzoNpG1Ptq1uAWWK0Ef6yhnnq/gK4jiR21vKX3Oj9ZsmO+hBHX1W5gyfLE
	 w6cLmOHAKk+CpPgLCYGeMFY+uifofAusL/gzgycwyAN4GxT68ZrF/cJifYC2n9xGz+rIB
	 mqI2pFhycHPqIU87WRzjpaYg5uybwJ5FOfHU7W38yzOmFYwOx3/0YtmZ14QgWg4HzU1M7
	 hS9nO0Su+rjiz9daS9d3btWtYQjcNC4/Sj9bJLFjhQL1rMwaD0n5tjXn5YDLWrmJxniDH
	 34jqA/bENLUOAeE3BX5xAj/SQc6GgXrAdQn4uBUD41fkSXr3+kAHpP0m+7dac3yW21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201888;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=WVgGyGnq08lT0iT6cOazG/GY5iOe7JPPMQogidnjXCs=;
	b=t2ZuS4jIt/VHKNtDSe1kWeFE/6s/AU4RbB5paJYXDHI4/DGXH5yslqfomrKE7qCmihf7
	 3dQLy/FIeECZmKTj3bnFXR0jMQ+PrTWhV+n3gejlHUBqyg7Vy2uzzOegk7FuAzfn6L/za
	 eJa6aNX5toH11OrUU4lHwbbt8AlU72Bl5ZHsU/QZF3SBjBTjZPDY1S7cKNbSstySYrUJQ
	 Rmss04UiY6wrtU7IE5c7I1g1uS0xfzmqFJr9geldLIe449+iffiMYhinNcWlDFvzSwD1+
	 +a3MNiYu/Y7EkOX+cEldvHIfKzq91Wth3HoTgoKy0OwzrmIdg7pzgQdspm9kOciKaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BzG8FOir;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UsArQyVJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BzG8FOir;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UsArQyVJ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAA2606A32C;
	Wed,  2 Dec 2026 08:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BzG8FOir;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UsArQyVJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BzG8FOir;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UsArQyVJ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1415D22179;
	Wed,  2 Dec 2026 08:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201886; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WVgGyGnq08lT0iT6cOazG/GY5iOe7JPPMQogidnjXCs=;
	b=BzG8FOirxxyLO6WDWnbzWyu8EzL5nMLv5V/IqKSsjRMyw0KsiyitLIH5ZCfIKjVkuZ2wgj
	hwfnt3ScJ7Ay8+UD4h4Vwn/ZCwl3Y0P7TEE+SsLzvcWMCxlOuoqtlXKN/YSDP7P7AEwGIg
	zp/8T8IYcAck6xyPVQGYwHBX9+ygVQo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201886;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WVgGyGnq08lT0iT6cOazG/GY5iOe7JPPMQogidnjXCs=;
	b=UsArQyVJ+klR/qTjBoXA0Yu9I4Wx8y6gGPnPdxigFdNt40VnLepHiHYbwBE8CJwhUHExzn
	ZyczX4tjGZbPNtCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201886; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WVgGyGnq08lT0iT6cOazG/GY5iOe7JPPMQogidnjXCs=;
	b=BzG8FOirxxyLO6WDWnbzWyu8EzL5nMLv5V/IqKSsjRMyw0KsiyitLIH5ZCfIKjVkuZ2wgj
	hwfnt3ScJ7Ay8+UD4h4Vwn/ZCwl3Y0P7TEE+SsLzvcWMCxlOuoqtlXKN/YSDP7P7AEwGIg
	zp/8T8IYcAck6xyPVQGYwHBX9+ygVQo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201886;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WVgGyGnq08lT0iT6cOazG/GY5iOe7JPPMQogidnjXCs=;
	b=UsArQyVJ+klR/qTjBoXA0Yu9I4Wx8y6gGPnPdxigFdNt40VnLepHiHYbwBE8CJwhUHExzn
	ZyczX4tjGZbPNtCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BD06613505;
	Wed,  2 Dec 2026 08:58:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id brPzJp3dD2udDAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:58:05 +0000
Date: Wed, 02 Dec 2026 09:58:05 +0100
Message-ID: <87h5gwxdnm.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hwdep: do not free a still-open hwdep on single-device teardown
In-Reply-To: <20261202100703.1-1-xuhx@hust.edu.cn>
References: <20261202100703.1-1-xuhx@hust.edu.cn>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,hust.edu.cn:email]
X-Spam-Score: -12.30

On Wed, 02 Dec 2026 03:07:03 +0100,
Hanxiang Xu wrote:
> 
> An independent teardown path calls snd_device_free(card, hwdep),
> which runs snd_hwdep_free(): it kfrees the struct snd_hwdep without
> waiting for hwdep->used to drop.  Open descriptors keep
> file->private_data pointing at the freed object with the real hwdep
> f_ops, and their in-flight or later operations (ioctl/read/poll and
> the final close) are use-after-frees.  The card-wide path swaps
> file->f_op for stub operations, but a single-device teardown never
> runs it.
> 
> Refuse the free while hwdep->used is non-zero: __snd_device_free()
> still unlinks the snd_device wrapper, so the card never revisits the
> device, and the object stays valid for the open descriptors.
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

This is no-no.  You need a synchronization before release, instead.


Takashi

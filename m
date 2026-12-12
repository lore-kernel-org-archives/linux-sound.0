Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084141;
	b=g2ouqnYtegqRVo8JmdvCvQGMFHG3wM6erFM3ZUumsQqN75GwpMIDj+mjEtig9YSTB+f2
	 7RH1RHeazRKaEoG2Erwd0cYH5VS/prFU7+g9MQdLZlAMD23S79eHX6fat9xt5pocYp1Oa
	 bNPHIEQ57sJZaTrTGxRwNamhI6Mp0BGOa6xRr8KEil32jRpQMnn7tzdMI/oKHwh9aaM84
	 hGt7wzjJICXZGeF5DFVrs3MavlOWUKBsQCWJKIkW2iuc8FSZZMDX/Oz04A4y5/0JwjR6n
	 5x+8KANsAE3amZJ4EmLLm73vrSs4c+tjn7eNw5TCv40kSA8zddJ64ZgReLiw0p0ZqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084141;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=9eVgUDkSpSG9iO9aCIaJLpAxXBKnFxsy7jyto24tqGc=;
	b=jYc5HydbRciAee5ZcrV6aY78dltZbQRaWol9j0nDHynkPORi14idZofWTPNXdCJQ922O
	 LRP0FYWtv4M8h/shVL1KzQdsDKfAli4TgM5FED5DUQr1l7VzrKVYxX4Rig1nd0Ie6/hgB
	 q1YLDGjrakzySJNMOQFv1UXsdrPo/ReJTFHdYyui34n4eK8AtSc/ujvpxxaR5skKrB7EE
	 +IwhH13Nw/zq2eXOICblJ5yETQhhRrzt0jsaxvs9rwK0EUTlnSZLFDbgMU5UITBunQ1lp
	 2B4bteqjRMkPJDRMuFNq+AirnGUjGYqhIFvKJ+0HIqKpdMiRfCNwUlK1dzoGklrLDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wafVr3CB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DD1NEL9R;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wafVr3CB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DD1NEL9R;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDFB606A32C
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wafVr3CB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DD1NEL9R;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wafVr3CB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DD1NEL9R
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 55F26220FF;
	Sat, 12 Dec 2026 14:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797084130; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9eVgUDkSpSG9iO9aCIaJLpAxXBKnFxsy7jyto24tqGc=;
	b=wafVr3CBQknXYD7/B6kgdawvkQujPDQLsPzAjIsv7UYaMpWQiwHEt9FISOH/HxmKaKtoc8
	acUFIBFPNgTUrxObH5yCkaRghbJjDqGsNGbR4d4vs/9YNtlMgb3kd429Me3ku9JoyaQVCh
	tDpZ00tRUXQcw6DKRC26FqTo633V3fM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797084130;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9eVgUDkSpSG9iO9aCIaJLpAxXBKnFxsy7jyto24tqGc=;
	b=DD1NEL9RDcFwdHrm/E//RdwAnPnxXxkm3Jw2M6ynoR/N1A1DIJx/suWodfoCulokCJ+uJT
	CP5jZy+j69NBUNCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797084130; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9eVgUDkSpSG9iO9aCIaJLpAxXBKnFxsy7jyto24tqGc=;
	b=wafVr3CBQknXYD7/B6kgdawvkQujPDQLsPzAjIsv7UYaMpWQiwHEt9FISOH/HxmKaKtoc8
	acUFIBFPNgTUrxObH5yCkaRghbJjDqGsNGbR4d4vs/9YNtlMgb3kd429Me3ku9JoyaQVCh
	tDpZ00tRUXQcw6DKRC26FqTo633V3fM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797084130;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9eVgUDkSpSG9iO9aCIaJLpAxXBKnFxsy7jyto24tqGc=;
	b=DD1NEL9RDcFwdHrm/E//RdwAnPnxXxkm3Jw2M6ynoR/N1A1DIJx/suWodfoCulokCJ+uJT
	CP5jZy+j69NBUNCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 88F12134B1;
	Sat, 12 Dec 2026 14:02:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tffHF+FTHWuJNwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:02:09 +0000
Date: Sat, 12 Dec 2026 15:02:09 +0100
Message-ID: <87h5giwqam.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: mynameisjune111@gmail.com
Cc: linux-sound@vger.kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v35 01/16] ALSA: pcm: mark stop-threshold accesses for capture policy sampling
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-1-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
	<20261212-fix-virtio-snd-recovery-final-v35-1-01f61ec0cdbd@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sat, 12 Dec 2026 14:42:10 +0100,
Joonho Lee via B4 Relay wrote:
> 
> From: Joonho Lee <mynameisjune111@gmail.com>
> 
> The staged virtio-snd capture path needs to sample stop_threshold from
> completion context to distinguish free-running capture from bounded
> capture. Software parameters can update this field while capture runs.
> 
> Mark the runtime stop-threshold assignments with WRITE_ONCE and the proc
> sw_params read with READ_ONCE. This pairs the assignments with the driver's
> staged-capture policy sampling.
> 
> These annotations do not provide a transaction for the entire sw_params
> update. The driver serializes its cached policy and accounting with its
> own substream lock.
> 
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

Well, there is no reason that only stop_threshold must be ordered, and
ideally speaking all printed parameters should be.
That said, you can take the stream lock, get the parameters snapshot,
and print them out.


thanks,

Takashi

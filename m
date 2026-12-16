Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409322;
	b=W3tIdLcqwbakgTcMF1B5t/yTQRE2S80J6YGPtCDS6K21LSIDGsmj14ZywxSQYBmHhf+I
	 YDKUjO6I25f12ogQazVui/NdDbWNOUxfWtWfCqYuciXA5i7NQyj1Cd7zYvqiZF9PuvjlC
	 PX8sYiMHJcJt556eCY85G9JA4HjkSYF3oNY2AtQEleXeDEPX4MDujc392aJQLvcNpmwee
	 ziirpUtLa9oswmhX2LjGZ+5f9RhDruov+8/9nNUGKf1QzVGra1N8Ce1axqWH3eYfQ1RYb
	 z9dxi9ybXmmOAopjnRuS+rA01XzoyQSD7I4uyENujkAtYmz0sI1tKSJM7hf6cmYu5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409322;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=cVVPeMXcE/rPozJuTLHxq4aI93U/BneiBnBJY+HPPK8=;
	b=ldFKYZ0Kr2EwdBwEgp/+VlRGCveJHDh+4p1VR5Hezce7xzrhGNSZqrqXIcy4kkCj7jtm
	 Qb8htu2kPZ6RyIwFlqS3EHNTdHW2HuA2ByoYtbYnrUtV9RaR3CCouf50uqX17Dn1CM3/Y
	 vuePVAlPddCoNWcjjNhn2lVa/R5wBJCbpgOIsOVdEFQFywQ2LksbpI4WPcOnyKb33+r3l
	 Vv26A4amSZsnn/b232z3OFyG8dtjCX9bTXHVk6kfjxNHd3JMH+X4Lw/86McEZSeiL4XmY
	 VDVr+zCLgGaYdChhNayiawrwmKddX/rzhR1bejrpltDjRCnNVM9hct4w6AbOKr2EBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ahyo5OIJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UT7Q2dRf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ahyo5OIJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UT7Q2dRf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56159606A31F;
	Wed, 16 Dec 2026 08:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56159606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ahyo5OIJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UT7Q2dRf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ahyo5OIJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UT7Q2dRf
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 40D411F387;
	Wed, 16 Dec 2026 08:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797409320; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVVPeMXcE/rPozJuTLHxq4aI93U/BneiBnBJY+HPPK8=;
	b=Ahyo5OIJWNz4Gy7pB++Yt25EmRAAP+W5nR9cDZ9TeNtXa6gIpwr5FuVGsB5eZukAYVO6nH
	UOreGlKH30HonTlwahY8lXwzZCT7S2Kf/tU3XSzHH5qSBfJKIba9yJ/9FQjVBUU4ANlLKy
	3PieIR0yGcqGvsx3a9UxmwdSlIyHgMk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797409320;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVVPeMXcE/rPozJuTLHxq4aI93U/BneiBnBJY+HPPK8=;
	b=UT7Q2dRfoEPna+1nM9npnweluPyOIiXfDpueWQx0J7jgGsJ9mK4KkyGriTDtO4nIqrYw+h
	UgimD4vfcCr7KBAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Ahyo5OIJ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=UT7Q2dRf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797409320; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVVPeMXcE/rPozJuTLHxq4aI93U/BneiBnBJY+HPPK8=;
	b=Ahyo5OIJWNz4Gy7pB++Yt25EmRAAP+W5nR9cDZ9TeNtXa6gIpwr5FuVGsB5eZukAYVO6nH
	UOreGlKH30HonTlwahY8lXwzZCT7S2Kf/tU3XSzHH5qSBfJKIba9yJ/9FQjVBUU4ANlLKy
	3PieIR0yGcqGvsx3a9UxmwdSlIyHgMk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797409320;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVVPeMXcE/rPozJuTLHxq4aI93U/BneiBnBJY+HPPK8=;
	b=UT7Q2dRfoEPna+1nM9npnweluPyOIiXfDpueWQx0J7jgGsJ9mK4KkyGriTDtO4nIqrYw+h
	UgimD4vfcCr7KBAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 07EBE13505;
	Wed, 16 Dec 2026 08:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rSC6OSdKImshJwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 08:22:00 +0000
Date: Wed, 16 Dec 2026 09:21:59 +0100
Message-ID: <87v74t1vq0.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lei Wang <wanglei249@huawei.com>
Cc: <perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>,
	<sunyiqi2@huawei.com>,
	<luoxiaoxing@huawei.com>
Subject: Re: [PATCH] sound: oss: dmasound: reject zero sample rate
In-Reply-To: <20261216014743.1878293-1-wanglei249@huawei.com>
References: <20261216014743.1878293-1-wanglei249@huawei.com>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 40D411F387
X-Spam-Flag: NO

On Wed, 16 Dec 2026 02:47:43 +0100,
Lei Wang wrote:
> 
> sound_set_speed() accepts zero and stores it as the software sample
> rate.  sq_setup() uses that rate as a divisor when computing the block
> size for user-configured fragments, causing a divide-by-zero fault.
> 
> Treat zero like a negative rate and return the current sample rate
> without updating it.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Yiqi Sun <sunyiqi2@huawei.com>
> Signed-off-by: Lei Wang <wanglei249@huawei.com>

Applied to for-next branch.  Thanks.


Takashi

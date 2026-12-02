Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200326;
	b=GRUZEwc5IfVnbuszc7yVkHQwacXeOos6tjX5KJUjXy/o1Ml9ear4HxxQkbdcvcyFZmYy
	 9hi+7G4+ob+Faod0rVw8TsUN6Koeg8kv8rvO+JFp1eC8yrggcIdfmhcxkRZe3CBr4sxFE
	 v4aslQbiEzgHVnG3gSp/IgMz75nmlAT2HvZEusmuxQ90Fr785YYlwbTmq1mCI8Pb169jF
	 2gFAOS6cCbr3vH08bhfJvlCPVSskd7tErThuv/tzR9p8NKJf6eMNPVWzewi7ORSbhC076
	 KgMn8eB8JpFIi494w+af4gREaOanrP/notV/V1H9tjA86JEpu8Qpq3XnKznHt22aCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200326;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=dTc0ozh9CewEQeFwYFabIQ1hi1tzB6bgFje1Qhz6JQ8=;
	b=ELRpTMajtlBFiN6zamYN7qbMaoCVqGLjHqjqT8UeEjZeoIkhMsaij5Ah8nRMy9S3/a0d
	 cucB/WlD41Dtp2sWx7sq2P/s7ti/XIyp+msLh1AtNwGasWqUWWtzNocaNmmBRHto9/E8y
	 sD3zas7Tpo5106ByRlcjdX7dyziJXetLN0sLfnAxKhYBa/svAYKBzV78fzGCYB4e4SAfy
	 OnQsQ89qp9lhG7t9e9JWHOyw5DOMnP/k02LRfMc1d4ZD2nNFChG6TUr7u32k+4swy332Q
	 XnbWBOB7Be40YqqHCqpkb23Bh1oZBX41SgZcTTixLo56fF8eAnS9r+jowHq1NDq5lhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r1L8ZVj1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A13s+kzF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r1L8ZVj1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A13s+kzF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B81606A32E;
	Wed,  2 Dec 2026 08:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B81606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r1L8ZVj1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A13s+kzF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=r1L8ZVj1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A13s+kzF
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 98A0322252;
	Wed,  2 Dec 2026 08:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200324; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dTc0ozh9CewEQeFwYFabIQ1hi1tzB6bgFje1Qhz6JQ8=;
	b=r1L8ZVj1ZJhUiawKRZoNikFxsyEJJSfNVKQn81dxOvPiwJoVjcO4HmjAuXWDrmntd3jRN1
	aTn5KTRBP93FC2KwaCBHFnZYkCZYIl8aeolzCZmXDS0D8v0E4ZKBgcnx27a/5kL5amyJel
	8Et+RZ6QqBHaJmB/W0577Fh52FPOixk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200324;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dTc0ozh9CewEQeFwYFabIQ1hi1tzB6bgFje1Qhz6JQ8=;
	b=A13s+kzFuZq+J8HM9cseVFiJv8T76qKFmWl5FmVBrud3OWR8+FGzV/wuw1zKVI+jATTs/k
	v1g+QJoAT0ynfzCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200324; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dTc0ozh9CewEQeFwYFabIQ1hi1tzB6bgFje1Qhz6JQ8=;
	b=r1L8ZVj1ZJhUiawKRZoNikFxsyEJJSfNVKQn81dxOvPiwJoVjcO4HmjAuXWDrmntd3jRN1
	aTn5KTRBP93FC2KwaCBHFnZYkCZYIl8aeolzCZmXDS0D8v0E4ZKBgcnx27a/5kL5amyJel
	8Et+RZ6QqBHaJmB/W0577Fh52FPOixk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200324;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dTc0ozh9CewEQeFwYFabIQ1hi1tzB6bgFje1Qhz6JQ8=;
	b=A13s+kzFuZq+J8HM9cseVFiJv8T76qKFmWl5FmVBrud3OWR8+FGzV/wuw1zKVI+jATTs/k
	v1g+QJoAT0ynfzCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4E33F13505;
	Wed,  2 Dec 2026 08:32:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cDgICoTXD2vGcAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:32:04 +0000
Date: Wed, 02 Dec 2026 09:32:03 +0100
Message-ID: <87wlpsxev0.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Munique Feitoza <muniquefeitoz4@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Fix Mic Capture Volume resolution for WebCamera 32e6:9221
In-Reply-To: <20261201183231.34279-1-muniquefeitoz4@gmail.com>
References: <20261201183231.34279-1-muniquefeitoz4@gmail.com>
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Tue, 01 Dec 2026 19:32:31 +0100,
Munique Feitoza wrote:
> 
> The WebCamera (32e6:9221) reports Mic Capture Volume with range 0..6144
> (0..24 dB) and resolution 1, triggering:
> 
>   Warning! Unlikely big volume step count (=6144), linear volume or
>   wrong cval->res?
>   [5] FU [Mic Capture Volume] ch = 1, val = 0/6144/1
> 
> Add QUIRK_FLAG_MIC_RES_384 for 0x32e6:0x9221 so the mixer uses a 384
> resolution step (16 steps of 1.5 dB across 0..24 dB).
> 
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

Applied now.  Thanks.


Takashi

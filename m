Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227821;
	b=OsVvbYebX1dLv3yjr7M57A78HOhFa+rEYh+PLEwPqS1DIjHF/5OHy2D/LVhLjm6EP8eA
	 5MURqIIJAjUSEcKDXKNmxaZSBMgYpMlahaYSZacAchwm+rqbLSc6VZxvU+RMrZRl+HBtF
	 i+ODJAMuXnVcbl2GVCunRZE2lJmH4EP52h4/q6kxHxi1/0LTwcbBoGKceKBKQcvOqAAc2
	 1fp5C9gZ8N++vOHfHPYYR9T6OdYdWKb3zAW61fFJHTgNUulSkNb8FSf9lRLCvj9IDsGkb
	 qv4DKQdD9rEoqitS/+4mREqOKSG19Q+NMtstSQy+JoylioMWkKvoklcg3541cnGq3JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227821;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=pcnmOg5Zq8rEpyMR1M+EsQ4HlLarFF3j9qLQpMX19Es=;
	b=mjIg8Z2O6Uwu3PFnGjfhk7rwX5Meaj70CXiT7IUTgjjqv1dPDbzw19z13FTBWTdZudWT
	 kJtyJ7zztr5kyzWs72a7NfY4BTjG44jG9yCEE23lt7eme5ztu1fckv0QxF7+1j9m0W1B0
	 aNZFiF/t8duXWDiKGawuOfNetihIk28Q0DQfypNaVtkjt9ddAvAJUNJVr19iLehaX6JUw
	 KGR434hxtAm13CLxOmcEUhUxJzp/VHtSyACkDFYwQApI1sFkPYp5NPjya+yH+VCJVMXxg
	 960dq/djoCSV3LwCHfJrT0K1WUdyv7HVSE62BbcakpbiWKBIOXLFvM1pmQ0uu+vsqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PY9bWS6q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TP5v3vmE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PY9bWS6q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TP5v3vmE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AD6606A31A;
	Wed,  2 Dec 2026 16:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PY9bWS6q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TP5v3vmE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PY9bWS6q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TP5v3vmE
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 618C020153;
	Wed,  2 Dec 2026 16:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227819; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pcnmOg5Zq8rEpyMR1M+EsQ4HlLarFF3j9qLQpMX19Es=;
	b=PY9bWS6qF3O5VKIECiEupvet+WB6v+oIE7Ly7ngSNHNbZYNWFUf3C/122FGbbpiJlufJ+K
	CBeiJYyR6GkPKLCkqmOsCBz3WoUP3MXB+EgfmtzHjIeTeE4PSxR9JmYfxfLqpw3u2UOgFL
	gw0bEsmM5+rt2hCR+wgZKCcLEzaABPc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227819;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pcnmOg5Zq8rEpyMR1M+EsQ4HlLarFF3j9qLQpMX19Es=;
	b=TP5v3vmEYs9wqwAZOw+FMV1Bs0VwPeycPkSsD2hlaMfGPteITFV4OF5uDDtHfWWqO06Hdu
	ICTM8TQolpSSvZAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227819; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pcnmOg5Zq8rEpyMR1M+EsQ4HlLarFF3j9qLQpMX19Es=;
	b=PY9bWS6qF3O5VKIECiEupvet+WB6v+oIE7Ly7ngSNHNbZYNWFUf3C/122FGbbpiJlufJ+K
	CBeiJYyR6GkPKLCkqmOsCBz3WoUP3MXB+EgfmtzHjIeTeE4PSxR9JmYfxfLqpw3u2UOgFL
	gw0bEsmM5+rt2hCR+wgZKCcLEzaABPc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227819;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pcnmOg5Zq8rEpyMR1M+EsQ4HlLarFF3j9qLQpMX19Es=;
	b=TP5v3vmEYs9wqwAZOw+FMV1Bs0VwPeycPkSsD2hlaMfGPteITFV4OF5uDDtHfWWqO06Hdu
	ICTM8TQolpSSvZAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 006E31348F;
	Wed,  2 Dec 2026 16:10:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tNgGMupCEGsVTAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:10:18 +0000
Date: Wed, 02 Dec 2026 17:10:18 +0100
Message-ID: <878q27wtn9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
In-Reply-To: <20261202134028.3369-1-sreekuttan2156239@gmail.com>
References: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
	<20261202134028.3369-1-sreekuttan2156239@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 02 Dec 2026 14:40:28 +0100,
Sreeraj S Kurup wrote:
> 
> The shortname truncation check uses '>' instead of '>='.
> 
> When the source string length exactly matches the destination
> buffer size, strscpy() truncates the string, but the warning
> is not printed.
> 
> Use '>=' to correctly detect this truncation case.
> 
> Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi

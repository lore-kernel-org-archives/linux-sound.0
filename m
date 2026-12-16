Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435688;
	b=IQwwE0ISOG+8tWyFLkACPS+7nyVtZtTyL54aJDGTTJ+Ucrb2P9LXA3PkfLrLPUX18DUQ
	 BZh5sNnZHYsrLvNfYBWfTpuiGmDRTSe/Cm5RvuFSBE+lgCTpyjqgqKETrmuc3HPec9wHl
	 kQ8+j2AB9ShL+LX6EUp2hdlPtAx5IwZVoRdWdnv5lwG1ja1Hh6XjxuDtE6w6o66HAIqvg
	 Kj6BmrB5HWaza6eHkoTudz9llhXebuUa46BT9+1dQzxLHrha/lcBXWmV50bMZA6g8Bd8F
	 P2jtLUelyWy3rxsPYwfE6f2ZHe4Mjc9AzlFUXFBeC8L8z8uzBC0MBJvkgybxfUOPYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435688;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=sKl6h8QQL4hPqvmaiuX+9B5WNcmUvuINyrEJOmDEPqg=;
	b=YWdXQD42voPBJn3majIRcSd48lovCApN8NlD79XWxkDHJjZkwJbvwo62Z8TEvYJ+eMnP
	 3eXUjLFYAjCpVD+MZHSEL0K+lAJby0tx9MI/qFjZpce8kCnEODsEf04WlM7YLjA/GTBpN
	 43FjJFLy96fMZfhVVNDQipL9VuyQOTYyJMPoawINyNoVU500vsX3N5PPUYuRfWGXK5p+G
	 3GJZ9IGN+A9UAU62NiwHctosK23rxxmZUMo9UgNopO/ntSjgb0roJm0E4yK1hfEKGMOhe
	 O8Ar2YPaAUwk9jsZstElehTzu50gKjvVHPyXRRiIzIu3uIHlgB72QTQJ0UAKpekf8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMTiSXgx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdUAezfY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMTiSXgx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdUAezfY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88D8606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMTiSXgx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdUAezfY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMTiSXgx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WdUAezfY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 422902237E;
	Wed, 16 Dec 2026 15:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435684; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKl6h8QQL4hPqvmaiuX+9B5WNcmUvuINyrEJOmDEPqg=;
	b=FMTiSXgx9xEsgO+j4tQusyw4kfgtW/WH6pK8TsoavyLo+P6X5sxU0q1uPuXg2SdW9OgRic
	PtXHj5iSHGpEAr2IoEPZxakLbbzmluwzC8Q/MRDzVpkh4GcBjfGaaqRMRqszbd9TBKAD4p
	3TQCos8+9fUDmz+nSiTpoIvDZ1To2zs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435684;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKl6h8QQL4hPqvmaiuX+9B5WNcmUvuINyrEJOmDEPqg=;
	b=WdUAezfYfY8nVuwmTZ2lqhHxw2Nr95iKsRaGmyKkxoy2+Mqwvobqs9izpgJl+JltoeHaO6
	tAKMQfK/p5NmMBBg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435684; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKl6h8QQL4hPqvmaiuX+9B5WNcmUvuINyrEJOmDEPqg=;
	b=FMTiSXgx9xEsgO+j4tQusyw4kfgtW/WH6pK8TsoavyLo+P6X5sxU0q1uPuXg2SdW9OgRic
	PtXHj5iSHGpEAr2IoEPZxakLbbzmluwzC8Q/MRDzVpkh4GcBjfGaaqRMRqszbd9TBKAD4p
	3TQCos8+9fUDmz+nSiTpoIvDZ1To2zs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435684;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sKl6h8QQL4hPqvmaiuX+9B5WNcmUvuINyrEJOmDEPqg=;
	b=WdUAezfYfY8nVuwmTZ2lqhHxw2Nr95iKsRaGmyKkxoy2+Mqwvobqs9izpgJl+JltoeHaO6
	tAKMQfK/p5NmMBBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3D1BA13408;
	Wed, 16 Dec 2026 15:41:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id aTtHDCOxImuhbgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 15:41:23 +0000
Date: Wed, 16 Dec 2026 16:41:22 +0100
Message-ID: <87bj6l1bdp.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [GIT PULL] ASoC: Fixes for v7.4
In-Reply-To: <179743377519.1234006.6702916290938719693.b4-pr@b4>
References: <179743377519.1234006.6702916290938719693.b4-pr@b4>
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
X-Spam-Score: -12.30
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
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,vger.kernel.org,gmail.com];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Wed, 16 Dec 2026 16:09:35 +0100,
Mark Brown wrote:
> 
> The following changes since commit 3bb8ef7119298ae3e24cc787d719dd79b60546e1:
> 
>   ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc7
> 
> for you to fetch changes up to 13ad872349939d516e1ffd3d7d81ff7fb6b9b91e:
> 
>   ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P (2026-12-15 15:15:53 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Fixes for v7.4
> 
> A small collection of driver specific fixes and quirks, plus one core
> fix for missing volume limits with some SoundWire controls which was
> needed to implement a quirk to protect speakers on ASUS UX5406AA
> laptops.

Pulled now.  Thanks.


Takashi

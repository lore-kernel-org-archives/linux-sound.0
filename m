Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825240;
	b=NldQDlruG15Ngw/UXkl8e/02nEsCZm9XnkhoZ9a3db18q7yn1Gv3PMb8tZSRs9sXEe2u
	 dX/IysgjN4SvvG7aoEof0WZHJe5Zfo5AZiObrpKvj0UZB0JhAQJSd0kayAnBWlLjdhLhC
	 vUHybCnNOetBfsxyiBGYNyxQkxIt8p0TagC4hsTyTxttkHWUW0yvCfRIC+EG1LASLt7La
	 SDItqyIgZBWPR/BdA/svEVBWK8MWdS3JFj3/s4ewewJBWJZfSTVcB4eITkozihEeqHjs0
	 Tu6+e9oJ4GgTdBLsti9Pfrr70I12SMBYzM44kzzZ92wdLTSYnI0yLOk47NqDcIV/New==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825240;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=Tet5nCi3OO10axOomkvCTfzA9WBC8Z3HewKSayWHxNc=;
	b=wAd9ZopgTL1nJoQahvyw961NOVIXRoEYKYJhxvIbZdySjdawxl11q4JBdBfQPORU4Um+
	 dZ3w4fK6zrhotzN6rj7cnSvNFJo7t1eHChyxFJpQ+wfFw1eIl/4zhmWnXXyMlmzm2mMK8
	 q4TK+Sb/uGKoGVvkWj596t+yq9lwCXcdYQZYs4tzPvqCimaiw9WG4SJihtdJLMbJKjsuE
	 /y/QmVTobptFbujPgecxNWQwrqlCcxt+S/BpFJXTESW8swhUBxBcKwQercQm5d+mH2rFE
	 uYSwj1BPEVYhHS8wraKePc1kN4ZJwF4QNenIK3y0XoVk+I8uJVisP9KuvI5KapA5Rrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1tzqkrDE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kBWyr9oJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1vWLkly+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Ur6Ey/ii";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD1C606A68F;
	Wed,  9 Dec 2026 14:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD1C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1tzqkrDE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kBWyr9oJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1vWLkly+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ur6Ey/ii
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AB1F11FDCD;
	Wed,  9 Dec 2026 14:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796825238; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Tet5nCi3OO10axOomkvCTfzA9WBC8Z3HewKSayWHxNc=;
	b=1tzqkrDE4u8QHr75SMbKekAtyuISV+bopJpsKWBTkDfITiRGEIfbXmLAmEacyTKOzNW4qs
	oEqZl3COTWIk947Rmfi2tMIicAAJz6YYKFFUbSCZzCGm27cEDywoYdFCo+tscSCHqcgmj9
	AzIQtabMUZejTmeot4u4D42ZdoKRaI0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796825238;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Tet5nCi3OO10axOomkvCTfzA9WBC8Z3HewKSayWHxNc=;
	b=kBWyr9oJ56M+T75Cy8O4fzNqa8QU8F6EDklTqFrfvq0YEqg1SsnQtk6XHVq/hgt/Bubf5n
	hlO48cG+cLwp30AA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1vWLkly+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="Ur6Ey/ii"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796825237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Tet5nCi3OO10axOomkvCTfzA9WBC8Z3HewKSayWHxNc=;
	b=1vWLkly+QuEt6nzP9CF8nB1dxIrAgXmXG92jo9CGdR2/Mb0nzxL1acz0ncNnuhKSId39sF
	pWKGuzttR7i4fyqpsV36Ww7rfjan7oykZaMONrTVMcf/XTx2vBo8Ch/WXc9ZM6lmhkAvmy
	PpKR7b66XBrFCR9T3cnz0YrXhY7Ek5Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796825237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Tet5nCi3OO10axOomkvCTfzA9WBC8Z3HewKSayWHxNc=;
	b=Ur6Ey/iikchm5DleQLZXBoiup6t006w813w6JLP2Zior11xixbWAfaKTK7FpH5GPV0M3HK
	UK6RGFC2iMSB3sDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A3206134C6;
	Wed,  9 Dec 2026 14:07:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id X0c6HpJgGWtbKQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 14:07:14 +0000
Date: Wed, 09 Dec 2026 15:07:14 +0100
Message-ID: <87v752a6p9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH RFC 2/3] ALSA: usb-audio: allow overriding mixer volume minima
In-Reply-To: <20261209-sound-rfc-v1-2-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
	<20261209-sound-rfc-v1-2-da82e842da35@linux.dev>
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
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: AB1F11FDCD

On Wed, 09 Dec 2026 05:34:46 +0100,
Cryolitia PukNgae wrote:
> 
> Some USB audio devices mute the output over several volume steps even
> though these settings are advertised as part of the valid range. Such
> devices need a device-specific range quirk to make the hardware volume
> control usable at low levels.
> 
> Add a mixer_range module parameter to override the minimum of a Feature
> Unit volume control. Match the USB ID, AudioControl interface and unit
> ID instead of relying on the device probe order or ALSA control name.
> Accept multiple entries so that a single module can handle multiple
> controls and devices.
> 
> Apply the override after the built-in range quirks and before computing
> the dB range. Ignore values outside the reported range or misaligned
> with the mixer resolution.
> 
> This allows users to test and report corrected ranges without having to
> rebuild the driver or disable the hardware mixer altogether.
> 
> Assisted-by: Codex:gpt-6.2
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

I think the options can be simple strings, and the evaluations can be
done at parsing the device.  That allows the values there a bit more
freedom, e.g. if we want to extend this for the max value or the
resolution, it can be updated more easily.  That also avoids to show
ugly uninitialized values.

And, one more important thing is to show an example static
configuration built in the code.  That is, if user reports those
quirks needed, we want to put in the code statically.  That'll be some
array, and its prototype should have been provided in the patch set,
too.

Once when the table is available, I guess we can convert many of the
existing entries in volume_control_quirks().


thanks,

Takashi

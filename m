Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229685;
	b=rs8lr76gnJ1CVpxxdw8hs0NPyxKSf4wAfVQ42LucM5VVXPVCl1z2JUCEsGYQO66XAe0z
	 eW7nApddIJLpq0FGdJqpjKFYWq6TbT+bJHb5Fqtm/IASnTTAm0T3iE1ZKexcCXnrUBL/Q
	 LFylkq28hH5qs+mN78Ei3w9sCHqSQBDwUiXW7DdFxqlyYpo/9101C2Ne9W/nNy3uLSZDz
	 zK5M6sw7h+rT4ZYh2lIUAkMcPNVU0Gn1gOIarfeO9KlqMIs69CADE3I5NJ6Jo/r9PIyBb
	 EqmmFEtotKZPb+cCRwyw4saueOPfVM4+7yneRbVTVbFs5N6VZ/wCRDwFj4x7d5MBwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229685;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=m45bCylJvh8byNWaUils40HamNQMDvL1R6yAxfU02Fg=;
	b=XxOvf7y9flLdULPOAuOQNc8J509y7t6z4S6snaB7xGzQ8CpfBxBQXxZwwfU/r/b845Fk
	 Iy2RoJqaSUTqs8JximiGcS3aTks/6IBBz2ryP996CVin2jwtKlxXBA48llvsfRREffzFW
	 68mRrY388mD69ZrEhb+eGBV3WXiOzlAyZHXsT0LRul7qT7Ev3A9wR8sORtgGzBwXsNy4f
	 kCecQ+aYZEKIFDwdGpW1D+8EENAx6Z0zEZoxT6+8vqT/8H6uRzs2014Rbgchzep2R2jLD
	 qKgE19ITS+NgHpSFvq1h5zTZtCLTWb4jsIIeCvGEUtT2f5GVn9CF3DYK1iYlNVs1l2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2Z5SXAS+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=REhqYGXn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2Z5SXAS+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=REhqYGXn;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0EF606A689;
	Wed,  2 Dec 2026 16:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0EF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2Z5SXAS+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=REhqYGXn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2Z5SXAS+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=REhqYGXn
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 19EE63376C;
	Wed,  2 Dec 2026 16:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229683; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m45bCylJvh8byNWaUils40HamNQMDvL1R6yAxfU02Fg=;
	b=2Z5SXAS+2aSO2e1Qq1kGQV8xVdi2lU8YEex5seV4AkJoDJSv76yzaMSOKPzJwihzxVGSpH
	wZfvC0Q5P3R6WXfyt6KmqU99mqePLxBFkQM+PDWdX3DBjfFnIxS8TX7SZFXpYRMpjZVucq
	vwkut+z7fQXWzhbfsCSFwrW8S09OveU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229683;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m45bCylJvh8byNWaUils40HamNQMDvL1R6yAxfU02Fg=;
	b=REhqYGXnzBa2swlWG1miVazrnthjVZ1unU2ZTJvQE+/qJPL9BfdeIc6l7W5ZQsjYZKgWmD
	m6fBAdiDYOsbl/DQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229683; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m45bCylJvh8byNWaUils40HamNQMDvL1R6yAxfU02Fg=;
	b=2Z5SXAS+2aSO2e1Qq1kGQV8xVdi2lU8YEex5seV4AkJoDJSv76yzaMSOKPzJwihzxVGSpH
	wZfvC0Q5P3R6WXfyt6KmqU99mqePLxBFkQM+PDWdX3DBjfFnIxS8TX7SZFXpYRMpjZVucq
	vwkut+z7fQXWzhbfsCSFwrW8S09OveU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229683;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m45bCylJvh8byNWaUils40HamNQMDvL1R6yAxfU02Fg=;
	b=REhqYGXnzBa2swlWG1miVazrnthjVZ1unU2ZTJvQE+/qJPL9BfdeIc6l7W5ZQsjYZKgWmD
	m6fBAdiDYOsbl/DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B7E7F13505;
	Wed,  2 Dec 2026 16:41:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OszRIjJKEGuhawAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:41:22 +0000
Date: Wed, 02 Dec 2026 17:41:22 +0100
Message-ID: <874icvws7h.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Stefan Binding <sbinding@opensource.cirrus.com>
Cc: Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: Re: [PATCH v2 0/7] Fixes and improvements in CS35L41 HDA driver for System Suspend/Resume
In-Reply-To: <20261125115124.9130-1-sbinding@opensource.cirrus.com>
References: <20261125115124.9130-1-sbinding@opensource.cirrus.com>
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
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 25 Nov 2026 12:50:42 +0100,
Stefan Binding wrote:
> 
> A number of issues in system suspend and system resume have been reported
> on the CS35L41 HDA driver. These patches fix some of the issues, as well
> as improve the suspend/resume code in the driver.
> 
> The main issues resolved are:
> - CS35L41 boot issues after system resume (on SPI systems using S4 hibernation)
> - a deadlock during system suspend due to a race condition with the filesystem
> 
> Also included is a patch to prevent issues with IRQs during suspend/resume.
> 
> In addition, there are 3 patches which prepare the driver for these
> improvements and fixes:
> - ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
> - ALSA: hda: cs35l41: Unset irq if not used or configured
> - ALSA: hda/cs35l41: Remove support for alternative firmware types
> 
> Changes since v1:
> - Patch 2: Added Fixes tag requested by Sashiko
> - Patch 4: Moved disable_irq call before suspend, and moved reset GPIO
>   toggle into resume_early, as requested by Sashiko
> - Patch 7: ensure DSP is shutdown on bind failure, as requested by Sashiko
> 
> Stefan Binding (7):
>   ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
>   ASoC: cs35l41: Prevent software reset when using SPI
>   ALSA: hda: cs35l41: Unset irq if not used or configured
>   ALSA: hda/cs35l41: Split System Suspend/Resume callbacks
>   ALSA: hda/cs35l41: Remove support for alternative firmware types
>   ALSA: hda/cs35l41: Store filenames of successfully loaded firmware and
>     tunings
>   ALSA: hda/cs35l41: rework how firmware requests are queued and flushed
>     to prevent races

Shall I apply this series for now?  There was a review from Sashiko,
and we can fix it later, too (if any).


thanks,

Takashi

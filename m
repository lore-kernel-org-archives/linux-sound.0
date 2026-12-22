Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951950;
	b=uziscPzs61QoXKY1BqDdMKHXOwX/jt9wLlDoLPA27hgJRwkUg8HmJ4rumstsfgqfheHG
	 BsrSYj3i562UVC86E8DzRcHXxbcIFTLBoBy6lC0R6PY5qUyXUaLMPGntn6MAVDWyk48Jt
	 0vrwX0jpqUrTqsbjMHmOjKRAP2kdIsne0sqSGG6hDPvzPQpFQ6/8MhXOrfVXp24IAG35a
	 pkASy3bEzgXyjeAXDmXqdih4JOAHl5HNMrVXe4sTdWRpI7utfqQcZm8sVWuAxCz/xuc76
	 q+ie8Ofn880qdHltUWymgmKkM1uYKRbT4SGNzraH/NHc8Em8H6sYkC48obXSYshNgDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=6a9K8Bz/zMrnZ5OcqDQMfgQ/rL9uYOy/oAuFI0DBRZ4=;
	b=c/wk4t4Rt63O6+h0q+E7+6tTD6/8aZ22mZi4eaRvX/nFOb3QmDnF8Os9HRnl/5Pwx0XA
	 4R/J8Mmey0frGN4iq12a84aVoxr0uA08TEd2HmIMa2HvoRPn54NbftHB++IxfnvkpCp8f
	 jmp0+xN/rhurl1z8jXBT0QFCt+nZpryHKspqUADFTux3Ct1fZ0m8Gss459jJhzDJiq/3U
	 qirXu7L9z2Zw5IPhQj2LfHHEX8CTM7JbQI7YlUepeQoyRYBp35tdrxFxI3VI8KDhehXO/
	 Xq/A1NuP34y27lC2Vvu8/vSqHbkaK11sx1Snib7bZkoGy6ZIoAE0gSQwCEot66VBZrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Llt1uA37;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E37606A682
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 15:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E37606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Llt1uA37
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bec6810a57so8864091fa.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 07:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951948; cv=none;
        d=google.com; s=arc-20260327;
        b=sYV8fRlEYYoBdtaS9IcwRal5KvxExwTSTa/vXAeYnn48WHLvVmy6GJaHnJy6gZkTO0
         jCNGJHmFwj5NTzeTGlz5Y/4oFn6jdghLAWxUDYNZ6vdwXsQYJIYhbI3IDISh+oJzqRR2
         COmnYFe7teqoCHFtJqWy7vqlsk6x3876pHFwxvnUn4rQSIUCsyxrqtRfwICPnHAo++bB
         3qLmRTigVGkcihNxVCX70AfdxigpZl9HbIfyuHBuAVpWCfftapsOuR3l89nJC/lRKfRF
         we5+CX2fqEipYUvRtJd7P9Xrasr/d6LUxH84GRR6I+R/QW+beQPmsPDorSUxfxfDbCJ9
         0nAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6a9K8Bz/zMrnZ5OcqDQMfgQ/rL9uYOy/oAuFI0DBRZ4=;
        fh=kpr3ikDI9t/iP00V5GxYhsBExhJhFddqJGY75LSRDmw=;
        b=FFUXk5dSuqv1bGmt04ELj2c01gU7lg6Pyqga79FVRDwoKnCIts3ZFLx2r3ZuYZQQkk
         V+t/eVKC1pipgWVRQhwQtfgukooUBkYynrGw8LylZl7QVmhOSwJwbNKLtEOoOBEuQKeU
         CtZ3USjLpNj9h+CCKnivlvHOKwA56uE8H154IN4fKnemWbX182T14TNIE/z9HJCVSYYF
         L7AIeh8/N+bseeakUG7NqylYcJb45/fm1gXUBZAF8VQX+HO2xUBWrz2p4mumqLynNqbl
         RH856YztavKX/9Gi88pJ1GoN9YvUU2UO2z/KJOxZxVvv7lcwXRsipz2dJkyWTA0rWBih
         Knuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951948; x=1798556748; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6a9K8Bz/zMrnZ5OcqDQMfgQ/rL9uYOy/oAuFI0DBRZ4=;
        b=Llt1uA37nue3bEV6sA6LqZt7Lm8IOh7sKrPHi8cyj/A+Skd4ppBjxYTdaXW6VYV182
         SFviAY4mH6krhmNOA1S0Fayos8so2nxpuiygKKy1n/13astVuv+nCYctm1gNfuUPSG8B
         wtzZJkmHs164ZShBkfcfGeshmBLQRzvULIToZDzX4UDuCQ/9XkD+pfE3UPxHdGzJtvEp
         X5hZWem7/vgWIGGzXo1gOotJXtA3zitnXwEV8dOCYQ5bEMU8cKuoKl4f0ZPQoeOy/aR1
         PkwV3yE7P1tbvmBNs6iV0ZiJRteFL3CY1nfdR8hPj3rtObmBsy6a5tjS5G7EZqTWlHz7
         AoOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951948; x=1798556748;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6a9K8Bz/zMrnZ5OcqDQMfgQ/rL9uYOy/oAuFI0DBRZ4=;
        b=iNnLVgKAgzSWur856knUkoLXL5qq8di5QV6EXFTjSTfql+DAw2h82FL38Cmy1ExEqm
         B2x7GYjBqseDdDx/zT8F1385KMJww4pvfCPvdCgZcTTghX1yjpuOE2//O9HY91/L+DGZ
         t8vkycEJb5AfAUijUQIt8csQsCzJ/KajKiTgeoibuv4FcZjKp94Ct0gb9kD94Tu+Ca1j
         9599LUZPUsqRhUkAdBZj3d9hNShrUDBvnM4VbZNgcksCQmNV2BgarCn3QdW2QflGx9wP
         q0zVU7U/nZPNRJtMdW88H5nRlNlmh3B9mOqAfgG3KvPm5J1qlGM9uwWzewXVoU721bIf
         OV2A==
X-Gm-Message-State: AB4q+uHSSJP/MxqtuRdi457dEHvJSXDWbwDsxrkFxb/XPwNipnlXi9HF
	UHuCmBnG/qtvhASXOaNHKt0VfnhFEK+dEjkJLEq01j6c5cZbN9FpT0TfSe9bohDJVuWYckwLcCe
	rBUbla9TbZBv0vje2tMnyIw/Y5Zi0Q4S03hZL2dDu3g==
X-Gm-Gg: AZFdTZfGBwOHn9rJREk99uofo1psnahTTNdPmeGH0+5mhP8wyMQOla2VEY5xHPbhf0G
	4Y0K9FXddD1mPLqSJzppjSyOcvIZedq5Jj6LmZwwT0hdULhgJvfVZgGC0wfyYz3zAk8DUVaNN9v
	E/Nc4WudypqB6S3DWm86Dw2xLDypKMCwq/vHlVH2arO1MB82g4KaOMKT8XkTOAzOBO7ojAOKdSw
	0qGj39b1qSWYI07RQLzrx6Nscg6cO2fv8f0j4IwFODX/zHcc2EcHiy4xiJLRG1GGyldyI3xMovi
	HNwRHVbyGGqrLQfTLkohWNgCo9L8mJCrZHY01XEPIlApq6/8V6nLGd+GMZwhhK7UTjEFtnQhPE1
	cVk7DEOOXinoMk8OzgFCGvZS5/CW+vOB72cJItNycIvZwyNJ5Z55vt8KfUA==
X-Received: by 2002:a05:651c:1543:b0:3b4:9736:d882 with SMTP id
 38308e7fff4ca-3c24ecf50f9mr6630531fa.0.1797951947852; Tue, 22 Dec 2026
 07:05:47 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Shahaf Peleg <shahafp6@gmail.com>
Date: Tue, 22 Dec 2026 17:05:11 +0200
X-Gm-Features: Aa3M54o5LW4_0fCxjnUKXEjL8eGNUcejedF2vZa68kvYQTDFjmvcBzknizygOZA
Message-ID: <CAMF=-kAjynAmhNTv1ZgaXyzvo=hR2x_euh4Q=rAX33xnGGz-Rg@mail.gmail.com>
Subject: [RFC] Optional persistent ALSA VirMIDI sequencer port names
To: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I would like to propose an optional persistent naming mechanism for
ALSA VirMIDI sequencer ports.

VirMIDI is particularly useful for applications that require
persistent virtual MIDI endpoints independently of physical device
attachment and userspace bridge lifecycles.

However, the current sequencer port names incorporate the numerical
ALSA card index. When card enumeration changes across reboot,
applications that persist MIDI mappings by port name can lose their
bindings.

We have reproduced this behavior with stock Mixxx on Linux and
evaluated several alternatives. Reserving an ALSA card slot works on
managed hosts, but does not provide endpoint identity independence.

Would there be interest in an optional VirMIDI naming policy based on
the configured ALSA card ID and device number rather than the
numerical card index?

For example:

Current:
VirMIDI 2-0

Proposed optional stable identity:
MyVirtualCard-0

The intention is to preserve existing behavior by default, retain
kernel-owned endpoint lifecycles, and avoid changes to MIDI transport
or additional userspace forwarding.

Before investigating an implementation, I would appreciate feedback on
whether an existing mechanism addresses this requirement, or whether
such an extension would be considered appropriate for upstream ALSA.

Best regards,
Shahaf

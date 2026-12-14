Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223019;
	b=v064RMfV1zaYk5vBQFL5b2Zm4o5LZgbByB+cpbMrszOTORh1xUSEH5y0Rf9XISI+g7q4
	 16bYcCMdj7mEIfPqTc5NYdAcqJ6XwtbjeGgpR+ofmIa5bOCuxOHLXnr6Ix+EEpjbOFdOW
	 dF2ODjEjl3Pwykpl5qVuFQKq4mboE9bbXtN7Tt3QJzkPcemijgMKtptMXUlYQ2IrTGkwh
	 SXdbJg4KTQWTDf84NdEyNdP7R6WOXuQuXgcTf6bY9dkLYq769HqkV/O2/pMdmg3toc3+O
	 f5Tr/M0PR8JmxyyjX1jBGxwGSCfeXNhpKBIQ3yYqSv7az5lR0RmoYDnFGeO0nbrP7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
	b=uJyYTPjsQfWs62ICHTnaenKi2E2waC4mLzGzIUbmEDG00vs3lzn0aF8AWUquL5x2UuKP
	 DaeKlJrCzSAsLBSxFtkyvNs9zqItvTH2w4BcvXpxDa8wuIF9vQ+IevesKSnTURnDPfrCp
	 4Uao9Pm3KK88TQf8agHFIyY/130pDXjHEdy3JBE44+MU2A7YaUEFW7FsaAhGe+deCodPG
	 r37bzcKhkOgO3oBWvlfOlbpyZx0wJ0eNNKAOxXmqfl63+N7ygwJsEtqMmmc62SqWajeaU
	 soWTSa3ua8HYdTIpB08gTB4ETpGnogooAWA8o/ZFxogtsn/L0redwzj6twQN+Xrv+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6XAVjY3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFBF606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 04:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFBF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6XAVjY3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso811675eec.1
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 20:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223018; x=1797827818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
        b=g6XAVjY3OD1EmWi2JDxnr+kT9zvOF7AsqrqrflEbzI0E2YuHwkAGd9xrtGvFsjIt/r
         C06tpjTh6QE1Ghc+oCxfbPGThJG+udCl4Wl8kck0n+F779b7jhvFQjdyUOYRY53z0rPk
         /2WWW3U5U2d+/0UgsHiEkkg7sJKa33/1enizi/67Hz+0YcuGdM6ZXIiRxA2K/F87BnoO
         UE+w0k5qbBEI8fMAILGJcH2kU+8q3bm7bClohEV6S98URxLXY4ywpmZvfYbgaMFSldXZ
         PpHTeMqUIMrk3Gp4XNKVUfR1n7pxeMBOZ0u7oyaAQ++JrNE9o0o7x0OGhs7wkA7EZOYT
         H2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223018; x=1797827818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
        b=Ra9pTSoHGvAcj5H9JwSXKxkPZHRIHE4J7s0XeccEFGtd3PBPykIwcFBk07tKfxgClY
         hB0SPhwLAnP8pfXtjCHAWWwnG32iuY1jKlF7vY659PHc/WU7ot6NkCVKmGd/LUpVyctm
         4dKlawtd9H8rObudcAMNPg/bPWna6Qg3OiI1B9rrG7cukZJt9+348I+6XMM1G8Dcyk1z
         rtYkPRTEQZCaNFdDdM8cIj3y4khB9p/JPO/0RWTA1L2dmi44C/XYOQZ9FgxLzxQvztU9
         duPRiuiuuTtVp/15bemTvEGcHaTOSPLuxqTriN6mdGET0arqIYObfMwRLuiM/JPVaSJ3
         fAng==
X-Forwarded-Encrypted: i=1; AL+hErEHkQ/fw5Fr4W3XtmSjn3cyHiEXqDFhX9VKjTcI3WU9SB+xpE45D/FoKPeY+ZMp3xbhBK50Wjg8eFcwrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6pu8XPWXyrkPB7n2GoDeUqm/nrcHU0XUHzS7xpKWJAyIKjx7M
	uzDuN2RL040C13qymkToR09PW/2agP2C/UAWyMTYTwQm5kdEs+cUpWEq
X-Gm-Gg: AZFdTZfY1/7LCb9Abs7w0n/xwhaH+jwc/hOk1tAAx6I9AwCTusEkV4NRFcnmlfn/AmQ
	AlWRLSteNAnm1dT+2sSUBuxFIKNQ/zv8gCh7lm/4hIKkKHy7CchS7RdS2eLRRqqYbGuXZn1WMy+
	YnvO1UffNCG8CpL+7+gdLCvRr7IxlWdl9QM7mdutPPzRr++v6SAyWz9bpRYALSFL7UrTj78OQhL
	qaqQnaBFopA56fpXo9me0jVfaIJ1mppsom8YPiRpgfB7w6iPqd4ZPs7Y++wwgCHxywBWlJH2F82
	I+K/yeIiBUxvbr/1CqFVDQB749wO4AbDaY9J6ATmnoZMT05pSDH2r7ZElOL8RcfIf9uZKMZFXd3
	MwbuA4k65dP84g+6jLhyoy5QfSdd5o7z7yFn3bm/m9sDXuesYItQXHiTlLH7crAFMKDNqF6q85u
	b06x6EzYkqcEaUjHlzjGetG5Ej1y66TxppzpRO0xdeyJYQCofaKFg5ayBI2QwQdKiotQlcMX+JT
	x1u2P2bxH2F3Tbd1/2pHT13Da6KbmeeZdbKpkkssU0F7NKF29ZLMRu6GSwpqjgCIWOfIf8VjniH
	nIKzMEFvdfiOTKGiWkeSPPUUSMarYBhDPxKNv6QBUgoyfxA7OCLUyq7vDcs=
X-Received: by 2002:a05:7301:3808:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389f6455f8emr6639132eec.32.1797223018321;
        Sun, 13 Dec 2026 20:36:58 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:95c:2128:a1b3:c700])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm39438817eec.14.2026.12.13.20.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:36:57 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	yongxing.mou@oss.qualcomm.com,
	kumar.singh@oss.qualcomm.com,
	srini@kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-sound@vger.kernel.org
Subject: drm/msm/dp: audio playback fails with -EIO on modeset while DP audio is active
Date: Mon, 14 Dec 2026 13:36:42 +0900
Message-ID: <20261214043642.2558980-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I am encountering the following issue and would like to ask a question.

Issue:
When switching display modes while audio is playing via DisplayPort (DP),
the application currently playing audio receives an -EIO error and stops.
Furthermore, the mode-switching process itself is delayed, as it waits
for the application to close the device (up to a maximum of 5 seconds).

Environment:
Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon Q6A DTS
series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version firmware.
I have confirmed that the relevant code is identical in linux-next
(as of 20261211).

Reproduction Steps:
While playing audio over HDMI using speaker-test, switch the refresh rate
from 74.97 Hz to 60 Hz using modetest.
Commands (hdmi_dp is card 0, device 0, the HDMI output):
  speaker-test -D hdmi_dp -c 2 -t sine -f 440 &
  modetest -M msm -s 36:1920x1080-60

Log (with drm.debug=0x100): Mainlink turns off -> speaker-test terminates
with error -5 -> Audio disabled (0xc0) -> Mainlink becomes READY (total
duration: approx. 1.05 seconds). When no audio is playing, the switch
takes approximately 0.11 seconds.
dmesg (drm.debug=0x100):
[  374.523768] DPTEST: modeset to 60 Hz start
[  374.654478] [drm:msm_dp_ctrl_push_idle] mainlink off
[  375.656487] [drm:msm_dp_audio_enable] dp_audio_cfg = 0xc0
[  375.664774] [drm:msm_dp_ctrl_enable_mainlink_clocks] enable link clocks
[  375.701005] [drm:msm_dp_ctrl_on_stream] mainlink READY

speaker-test:
Write error: -5,Input/output error
xrun_recovery failed: -5,Input/output error
Transfer failed: Input/output error

Switching back to 74.97 Hz after speaker-test had exited (no audio):
[  384.569174] [drm:msm_dp_ctrl_push_idle] mainlink off
[  384.680340] [drm:msm_dp_ctrl_on_stream] mainlink READY

Relevant Code Analysis:
From reading the code, msm_dp_display_audio_notify_disable waits for
audio_comp for up to 5 seconds before stopping the display.

Note:
This thread might be related to this.
https://lore.kernel.org/all/20260616151252.3599089-2-kumar.singh@oss.qualcomm.com/

Question:
What is the expected behavior for handling DP audio during a display mode
switch?

This inquiry includes information researched with the assistance of Claude.

Thanks,
Shigeaki

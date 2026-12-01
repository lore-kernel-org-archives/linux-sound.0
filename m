Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130942;
	b=YSunnQqS5rhzAQ49Xpltl3bHHhTB3lpWeM/xfGtv1B/IOMwRn1gLi+JBW0+BTk93285R
	 30n1axIlQO0C5T+IPmBnmn5HEVS9UA1NEak1u8gelkToAsf3Dve6IbS3fEDoOxHQL9vIt
	 UY/teIKXAhTaSieVHOuF7FeVH5nvOIg+TLpMfKD42zyZwoVChpngGMvBoHqFHVr4TKpuD
	 xfGcozQESiWegbv8WimnLTzdoB7i8NCfao9lhpPSb6nCvYIJB94FGs+qK1zsiunRv3DEW
	 qVwmdEeKFfGcxN1tCgTV5Nxh33SsOEAnrYI6gj931U+caQ9HjmSYjY6Dtu65OdjKIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
	b=kqHbzNwmntEObNyMD1lc/QyKqWENYkInIYDatg2NBcnlxD0fIU/wjmEUZ2/souh3HORr
	 ZZpAlzqjvpIHZRya2B6PJgFQrYhXoIUUaqPrE26Elqvyhb80lcFV0yIHSvBgDXkdadoYJ
	 9SLAv0yJ0CjqyQImvqxM4pfyD9hzM4M/39rGeLmiAFsQnTx8fsCij25uk+mADLiwvVHtl
	 8QZ3oY/j/ress20JxpDVUhFi+Z3/aIEu+R4zWmNwKw3Nhurwm5ZlDPYWkcYU/eGcoGEZu
	 6v8X/iLUh/mJE/gb2in+7ZR1r/U/0iMW385uq2+/I1NN6d0DOUvL2KEfXh7d6SU20Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=bXS1q0DL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF4B606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF4B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=bXS1q0DL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7540394f8f.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130941; x=1796735741; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
        b=bXS1q0DLmBk5m9DUhhD7C2dz55mg+HpqiuKu6SJYzKm87Ec7TzA/SA//UM3VzwOm6g
         2mgN0hkkA0hZjTs3S9aFYpvwIhPMypcYibpJ7cG2sl/V9tk93dUmaTZVvtc+nda0K9kq
         hZbdJ98NaP7IynArbJSmwr0bw2+Rffaq11guo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130941; x=1796735741;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
        b=kALmudBxDZMVAP+oLBJNhB90ZeR6dyFepFUaiS02gItpjucmANN6C6VVLUXhBKRcWU
         MZe+VydsDdu/1ybMPbqIme9A3J6GCgd6EKAs/t7Oeg6PAMwUHy9X8hs8TKe9nGf5ptSr
         1kXTJHZUfwR4PLhpR5cMFzU2V/PYnoNtjCUouNkkry4/2GVLxKPAeklcgY5GL7xGEEKC
         LpktW4lfop2oH4W/24sTYKm5vK7lPA6G9k8HCOezxoFvVcIDMT/mULYfJE0pHeFW3bHK
         cs3JX1VLooJ4RNsoLYrQHHV+JLySTxnUyZ0fRAG6+/Bj+srgbkQW/ERs5pqJ87QAORpl
         E3jg==
X-Forwarded-Encrypted: i=1; AL+hErEj260rmn3osOiHTGDqNfzqtReWT3ivVfv+3e9zPGoARAKzob9Ago/UKWq0LmBWMO/plqApXk0RSgxH6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9EaV+0FcuqPzQywQNEikvWh7lcyes5vQSQFUE+RsDtftgYv8YC
	qJ18AOhP6A7S1QQZpEl5Xn8NnZCU0DWEYOvdMxkdpv4kLnZbif8LOnFJSdHobFF9DXz8zQjM+PM
	zJaOSyyzkhVbbq+PoVO5AT/oQDqjfbYXth/23G+uLzMudMmvdCFUOWsbt4qNqCeX2XZx5rrRY/Q
	==
X-Gm-Gg: AZFdTZcQqzJd5ik2eqlPgxKcQnnU2YFIrgPiiabmvVi+V2BBXsEUABo6DN4gFO0J7Hf
	eqRG4WCFreLynOn8Wwyfg+UOc/g4pW1aEiyJodhArmZjUE2NK/gcpmOIEpChcLq9DDosn9a6NkO
	U5ojmuLZJb1uxIrHlFX0yE/PwSI8xiFQDhienGyImWZ0KliBDpq6/huljDOerNwxi5fb/UF87AI
	BQWvo5d1XD6s3jg0fKjFJQlA/wlUioBqV63Gtk9WBbqu5xZmAjpx+obZGLCnV987IJyNN9/4YTJ
	gfDHyvG+3nR7KSkG/MVrChZEpUX27YFT/VW5qQkD9pphxAlpMPwDvRUuTTF+Nig+YcwvE0GvwJa
	MqI9HBor8Z2hLTrPuD2diI/k5OZ2Cj5D2NZpa5wdpZquxqGO2njomV7N7JkbbWdBxy0uBlu9UTe
	2znW1ywcVrjgFVk7kkGN1ANEeUVagmy0BTOyRj7+cTtZ+R2ALVUFziVVxGwagm2ctEziSdLz5Vr
	7mjhDJvdPDA9//zUfPZHd5liMDA8MAfyoxQy2WwrmZYqUXddCGXShTeQCtp/gtD3VRigTVCmT3T
	2MwfFcb7mjWXcnIc28BjEgZkcMBx/kvC98mBh55xePugud2Ibp6gHZgGV7mp0Q==
X-Received: by 2002:a05:6000:25c2:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4abb51457e8mr91128409f8f.31.1796130940978;
        Tue, 01 Dec 2026 05:15:40 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm67851503f8f.22.2026.12.01.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:15:40 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] soc: qcom: apr: accept packets without payload
Date: Tue,  1 Dec 2026 14:15:36 +0100
Message-ID: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The check added to reject a header larger than the packet also rejects
a packet that is exactly as large as its header. Such packets are
valid: the DSP sends events and command responses that carry no
payload, for example ASM_DATA_EVENT_RENDERED_EOS. They are now dropped
with

  qcom,apr ...apr_audio_svc.-1.-1: APR: Wrong packet size

and the service driver never sees them. On a QRB2210 board this
happens each time a q6asm playback stream is stopped and prepared
again, so the stream never learns that the DSP rendered the last
buffer.

Only a header that does not fit in the packet makes the payload size
negative, so reject that case alone, for APR and GPR.

Fixes: e6f64f9b76d5 ("soc: qcom: apr: Reject packets with header size larger than packet size")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/soc/qcom/apr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 515729374762..55f9b6a4bb76 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -218,7 +218,7 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	}
 
 	if (hdr->pkt_size < APR_HDR_SIZE || hdr->pkt_size != len ||
-	    hdr->pkt_size <= hdr_size) {
+	    hdr->pkt_size < hdr_size) {
 		dev_err(apr->dev, "APR: Wrong packet size\n");
 		return -EINVAL;
 	}
@@ -289,7 +289,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 	}
 
 	if (hdr->pkt_size < GPR_PKT_HEADER_BYTE_SIZE || hdr->pkt_size != len ||
-	    hdr->pkt_size <= hdr_size * 4) {
+	    hdr->pkt_size < hdr_size * 4) {
 		dev_err(gpr->dev, "GPR: Wrong packet size\n");
 		return -EINVAL;
 	}
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.

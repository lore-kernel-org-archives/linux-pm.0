Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373430;
	b=vJrBXiHzmxD5sDHLszTeo2xaq6NM8NU5FvFznAVrU2dfUpkAZZPW5pEw8r6qG4m9feS4
	 LUWk2izr3gwPY3DCZ9vR/ocbCig93hbxV96fm0KEqcjdGNjJqRFIv544wZlNffe2xLa7s
	 A3tyElcu8KUO4BsLcxuB2umr3RPI27+6l80jJAtkLZ4VvOPABkaOsiJb4Xvq/Hhluo3dP
	 ZpjeZ6VAdC7bHe+TRzQKU+SlZI7wVoeixZb/qQ5iz55IglgeI/tulYJbpnLYKi+NDLEJC
	 TvRP7/OhPP1TpTg8hFh9OPkzpQ9OfPX8lnnsBhw9KjGYhR7eqPDfBXbOeisvpDW+NSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
	b=A0JHvmvNwBMAg4/Zky0eSTotcZyJSC9q+tjh1rnDkKyxYlIqYTEqaU4OW+SU5zI+LSam
	 07rx0mBs0KZj3iCKT7hAEHdt2H7wwzs6eoXfsZ+UG+Vl5/03enwZCTkEXGBoJwkBpRE0o
	 ktwDktmo0FqUZ1Kdk9Uu7GcptGwKovdQrLxeUzqOG5yaL3mISp7Oa7gktm93ugYAtG/1o
	 RzmCHInTwQ5PjEKIpeLXKr4gIWhgJNF7ZnXPbBGq8kZQBZf4ysOXk4xiY7kpwzmjvYqII
	 4Rw/4I5FRPA7XlRv3AypPY00vzO5w4cg5TO1vr4YNuLLmhRd4uCynfGvneKliZ2FDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LP5FcNf4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA82C606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA82C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LP5FcNf4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so808448f8f.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797373428; x=1797978228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=LP5FcNf47PjIHmuJT0x4zzbnhCVdXTQW1xATy5hos/p0gRWyKi/NUmjKLWhKhVJCnu
         Y+aG3WhHVhhJXuAwSAQCpX0bLgbqjnuKg/jFp2SiPJGqXfaaaIcSEWGlaL73NvfxgogJ
         FmfPCRR0FmJ06S4jTLz7kMX/Qz04n5cFB+eOKSQ7kBSBARicVvogo78EG3BTjK1+9Hic
         RAp0wBsD/Pehp7FtYdWeiejatNPrWuVZxv5gQM3Ddv4RUjkR+Urf/X93h2SGqyVPdhbc
         DqKMj67rgCV3nYFMi1nV2ZmmVxbanY8k9wnkM5t5WL/qrnSwgfIUdMWLC6Yw64d2jMwJ
         I3yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373428; x=1797978228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=k8lcMAU2SF1KBEhpLpvOwSyekIo6A4O2AyB18KdlXcvU9yh8kvlQrg41QB7Ey2JYAg
         2PqZb5HfjF95AZ9+P0bkfxFtlsdEL4PJLFY8v+m1P/f/2PcZXuJ3pop1aQv5BWFb4CyJ
         LwRemrRraPMNXRFh34KO2NgWPGcCJq5t28i3dXcmz6HRjFN3BCf+lCxaIm13kuo7tvaD
         PMw7AE5FTZKs4E8ba3axZtI8ot7lkNxc2fNG2YE7IA0P1pAbEWXAcULh2dsnSoNKvjY3
         v+EMLi7eN3Efrc4A3HXAFHlJWDefFzlNZakvet7IJgn0b2Gk+49x0JVFxtywYx+HoSXQ
         pgRA==
X-Forwarded-Encrypted: i=1; AL+hErEemlZ0l92vZyyp+osuQjlA6Xc7uyHCoX7e76sQ2A9PteqL1b1pFUaS/CYj5rZiYKQrBvw3zIAAZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFliNt4tdpy/4QZUTjRAUdEFPGoZ7oIk2dDgDM2o063Jx3pJGru
	XBAo50Q/PBlyk19bulEZEJehpEpqSHVPcXfs+WO/1cWwecD6nIDP9UAOQiFjd9NMlKE=
X-Gm-Gg: AZFdTZdHKYYB556H4Aa/qp8oEQCeLNiV/BvfFONWIhGDzCoVjwVA73yxpUkvRYOYPtZ
	nYzRb3dakOhJ+0XrwaoNm/hdj/Y3AlJIwT56CSzjB9J4J2MkW4bAKXS6kkV0s6vUX3w8nBfQWRv
	V1J0Wwo1tudrFK0LjEuLZ0gH66Qe6NvHL9xHMCMzZgYKjCY9Q73gqWMxVzvm1RBNfIW3WSuVj/2
	eWBZtmglAhdn8kiovErw/r7rQIHraWRbBFChZAYUiMfu2qswv+jforiUSZg3+yDi/ZHd5pWXdBY
	16U2lUNQDUfhPYidxJOB9OxbRyqKkQDXJf0tPmGx7Ae2/a+GJnEQHpkJs02iK8qPIbjsHh0F0m6
	J2y8vPBPqdLof5uTeUhCxrvYUkHhPs6OVewGWK+o/LsCVLmrGhy10JzrdY7KhpmOjayM/wDLKkw
	VIuL3sGAyUDDFPQuh75Jg77MLd1t9PSXXMZOHA3CJwmnxyzHWRv5I8I40gocHy0Eg/+IDgEAZYW
	28HcPGgjI7s0wdafArv/4/vnOnZC6mE9kQcjQJp239TDg58FFdO68lq85MQ4juuTNeeBF2yB+rM
	k8lAZt+IvVEQkJEr1HPGzNWhlKdS21Yl7fonxA0Ut4bjn2KVFwn6sWfytNmQel5UOZmArroT3Bc
	momMtg9262Rmm8Ga4C9ypaU46Dk4=
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4ea5c41f2bbmr1301508f8f.33.1797373427535;
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1222338f8f.11.2026.12.15.14.23.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 23:23:41 +0100
Message-ID: <20261215222341.64978-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
References: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shuwei,

Thanks for the quick reproduction and the series.

The mechanism in your cover letter matches the boot-time part of my
report: with every OPP at 1.05 V, the faults at ~19-22 s went away
(0/12 failed boots, against 6/13 with the stock table).

I am less sure it explains the silent hang. Two of my runs hung even
though BUCK1 could not have dropped below what either cluster needed:

- "all OPPs at 1.05 V": in that DTB every OPP of both clusters has
  opp-microvolt = <1050000 1050000 1050000>, so no cpufreq request can
  lower BUCK1. Under schedutil with the churn load it hung after
  37 minutes (one run). I did not read back the regulator during that
  run.
- "max freq 1228.8 MHz, buck1 fixed at 0.95 V": scaling_max_freq was
  capped at 1228.8 MHz on both policies shortly after boot, so from then
  on neither cluster needed 1.05 V. It hung after 8.2 h.

A correction to footnote (b) of my report: that 8.2 h run was not the
normal workload. It used an earlier variant of the churn load, the same
dd loops writing 4 KiB to a file on the NVMe disk (oflag=direct,dsync)
instead of /dev/null.

So the hang may be a second problem. My only stable configurations so
far kept the CPUs at a fixed 1.6 GHz.

Frédéric's BPI-F3 result (12 h of schedutil + churn on v7.4-rc6, ~10.5M
transitions, no fault) suggests that the hang depends on something in
my setup: the board, its 4 GB of RAM, or my 7.3.5-based tree. Thanks,
Frédéric, for running it.

For your long run, the churn load reproduced the hang most reliably for
me (stock table + schedutil: 14.6 h; all OPPs at 1.05 V: 37 min):

  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done &
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.05; done &

Since the hang took up to ~26 h, I would treat a run as clean only
after about 48 h.

I will test your series on my board, on my 7.3.5-based tree (your
patches apply cleanly there): your reproducer first, then the stock OPP
table with schedutil, a boot series and 48 h with the churn load. I
will also run a single 1228.8 MHz OPP to separate frequency transitions
from the low-frequency clock setup itself. I will report the results here.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre

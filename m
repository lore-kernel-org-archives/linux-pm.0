Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540146;
	b=GL7+QlXVBtGE5QbBjwqGMBI7PO89Xs09fUNBzraIARCqqWsLssQe+lv4bezO3oK1ECnk
	 bK7MSjO5hrV71OosGqi+fCKXTbl2kKhjf08l9NRWw2rHNOtXjsjwvASFFIMqgp4vmQjNf
	 XalJpQrRNxFdQ3aYrjKAJmVag5KA51FV3GfiaSpIHH0+qfF/CAjfP0/ThvDRvf7Dj0PaH
	 qJd5uAqPwwrd/ySNy/uCloDyJG+Y+E5hAOLUEXYuKo7B45T8p2qvLDiY2IB1MFvbRULTA
	 S35syD4DpmblHIIDcSj9av/TDLVOkoHmWq9OvE0zGDNWPnYLX/8jRfOkzKTJyYkdskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
	b=W0C0eNinAoIsmT1G/mzl05p0gUS+Ogm3nBIoCpQs/W+D0ynZRXcpvzbVMuv2C6Bg7L2z
	 ipsjLWTnhgnyE7cXWeM0SzsDI8iPeGjHM9SDMuzFXttTz6nDB/xZG9WdTuAjjDuDSEpmF
	 YX3IqgeAm8J6OrGlnCH+tLOHei6sui2I5FYVWkJUSc/oUWwz/ynnK0uWeHBV+Qn6+AFBz
	 woB2VpMtEcIXP6Nh9Vhwda3drTv6GQIpz/cnI6EsGqmy/AiiZljRUf/LXjCvBt66lxzwT
	 EWpRhzFRNdWW9ucfjMy635bEHXRAfGjnXWsCxWHGbLTXkv/XTr+uF/LKfJAfxa7OVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DmVwm/9H";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504F2606A32D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmVwm/9H
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94de109e147so135578685a.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540145; x=1798144945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=DmVwm/9H48yK8JVwLG4Q/B2cZ/HgPgEwlbTVSoX1HARU8jMQ9WmKd2afCfYF+5Vl6O
         c3H/qNnqTq8YIdFcHvQ27v6rWTSoF/DUsgGMZsOlIV8qIoW512jb7MrbO5wG9e5Pl0cr
         tt4YWaxX9h8JSb75O41i+wQGQE2FiTNmrVa5BPCLKseiEWsUiWHvsUh9h5m44OsEpKvS
         SJTQYUDxf9oqNhN+rPZsVNIIMICYYJkUIafwigzB9Zw2ZswGHS/DeHUeMCgOAfBIuk2u
         K5DBf9ZVIbdAMzIr5MDtOwuwGIsuSowuK8UPscXvoLzVDQGoIAi7dWA6v3WunJVsuuyP
         pGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540145; x=1798144945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=CERpavluCUG4pXTMXn+Y338sVck84yp7ANYPJPgbVcXj7/TFaTnMQqtasI41lzJkYO
         0RCct5m+m0/eCBY5ifUUFLxestbWy4SupIlYsJlg9K4H4YWTjRzVmlVb4olP3qPSeLsO
         MT6OM6u3BjRII3OmkrPEIn4rjxv7nnsYrz5b4yNtHx0X48GERbSGzD90ESNsNE0PG4aL
         ac5XvZaQ9sdZmGJozQcTGR8M0VLYRCyzrmetzBbqMtZ/rXKopoanFU1+WOXm1Sgi4DrE
         MVLEwiP5iVrpHcKjhiK/w34e2CrVbx2eEmd/pv423Mm2TVYWKOoWtsY2grTkg9PdngIR
         sGww==
X-Forwarded-Encrypted: i=1; AL+hErFI4ywnDRXjfj9QqvO8316z3VWDLLzdwyhHTjfpidZuAByVG8yssya/Eqn3VazxAWx/hNtvW2hHOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAXUo0Nu0LCBLBKbez3KR0FMawr7hly5axsyx3GISqxFw6JPHx
	6XZaEh0SHRBj9z9Capt24lAr3s0GcSkQEjOv6KDZZzlV0yIO6Da84LVY
X-Gm-Gg: AZFdTZeo2l9Y8+PkV70oBiYXXPkNqnnXMevagg9yO+53Tif+F6+0FzV9wTRv6zBjcgp
	cJDPr/JVCefesLRTORgZeuvZZ9l5PXMUn6o4xw3i8rYxSkzEeCz46Nik2VPdhWgFHceVtM7rDDl
	GGvXY9jC1MGFXNiF7VJXGVddoWxgfJXab2kFhPA1q2b4h0tLwVCw8SeH8dGUKQNaWFbZl786GBw
	G1uVqrVx+6jnXWc/Upr4/64YWe0No7M+HrUtrktLbtfrJA9DXkKYawy6nUZZXAfWtUP6HbUdFw0
	dnIwXdb2WfX4NXUjzT1UmHx37cH2P/73oKnmx+PLKZnGSaIHAeXI47IFDgVH6ftoJBKdiMcv6e7
	ngOPNs76b/uykBhP3nJzdnRpDy+Ke/ksdEQyBSxRbA4yPcIoCZTe4ah5uj/+9oJ8ETulCGvFZy4
	8EF/noEh4M7CBptgxKBYnB3lO3+h1xbRgcE6G6yrWjmjnfn/rVBXOdCgihdJA3SfOgMQbz9HRxn
	yH7U6Bb1otK3wga5v6LJ8jF+/WFIOMOqD+NLRvU80A57LZKikIWEp6oG7HNtc1b4VgsXbvDv8Iu
	ifImxN+qAnL8Of2BQ7WOYMZiXc8M6OYQHhMoDEII+Aovo+ksIxJv2AB5HgZlk/uTGi9RdOvlijQ
	nLpkGTC5u+H3M/nehVtXgdGU4AhdgVKkLiy5F2I/EMWRhkrmOPiam97+RVHWDR7XKMydMJp7AHu
	3K5DlRFsZk8fRh/4lBSzOIZzkm0men6/0m0YfPZ/hIACilNvv7jnvtVHNo64NrybDvqVXSFf3i/
	phW+W+qFtvyg4wO92vBYMx5+opazY09D41RiCMlUIoxs8htZ1bkAv9RAH9g0ta+GQ==
X-Received: by 2002:a05:620a:178b:b0:94a:7620:2bad with SMTP id af79cd13be357-94f11ffed89mr536687485a.15.1797540145161;
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:24 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] clk: qcom: gdsc: Unwind power domains when registration fails
Date: Thu, 17 Dec 2026 15:42:21 -0500
Message-ID: <20261217204223.54227-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

gdsc_register() leaves its power domains registered with genpd when a later
step fails. v1 removed them by hand. As Konrad suggested, add
devm_pm_genpd_init() and use that instead.

Patch 2 depends on patch 1. With Ulf's ack, both could go through the qcom
clk tree.

The failure paths were tested in QEMU with KASAN and lockdep, using fake
registers and injected errors: 32 of 52 cases fail without this series, all
pass with it. On an ASUS Zenbook A16 (Glymur, next-20261211 based tree),
boot and one s2idle cycle show no new warnings, and unbinding evacc-glymur
and av1ecc-glymur removes their power domains.

Two existing issues showed up in testing and are not addressed here:
- Unbinding evacc-glymur prints "unable to remove subdomain
  eva_cc_mvs0c_gdsc", as gdsc_unregister() tries to unlink it before its
  own subdomain. The domain is still removed.
- Initializing the same genpd again after removing it triggers a KASAN
  double-free of the device name.

Changes in v2:
- Add devm_pm_genpd_init() and use it in gdsc.c instead of removing the
  domains by hand (Konrad)
- Rebase on next-20261214
- Link to v1: https://lore.kernel.org/r/20261110173354.41274-1-jesse.casco@gmail.com

Jesse Casco (2):
  pmdomain: core: Add devm_pm_genpd_init()
  clk: qcom: gdsc: Use devm_pm_genpd_init()

 drivers/clk/qcom/gdsc.c   | 27 ++++++++++-----------------
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 3 files changed, 50 insertions(+), 17 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.0


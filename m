Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076839;
	b=HEArQOTN6d7LtvGMOfyFIKxDOb83RDgMbHG13kyGXNLtTXf1KiuWZf/oVS3B7+RCqf9z
	 3espVlvvfkv7YcE4xb7A94vxeYjvuDfy1+7hGBdsoUlsuSPHK++jYRUoAowPmOTATUwpf
	 qTT8UN/7RAVWea5wFTnh8/8iSnSy4qAENHOV1rXusR3c3tADadtwXNs0kyUY876gwsghZ
	 EAgn+DTqzbdreJMKdgrRvQo+TAve/26FQc52nry4SwxJsdEJ4+QeZBbYsHcdgoBMojjVS
	 plUqzcuQIpu3xY8+njCtpXFnbACum/E4YS4IbR6+GoQ/I9vh34cObvWeMBNiPxKOLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
	b=qVYtDhFHIUXkFXbJjWlumBcZtYtlUhAcMq5TSWuqt8DmiW/kX1vNjhtqRff5/xuytW7X
	 MMG7ItR3IdsKniNZQVwdT7eG3T2g/7jhU8QItdn7Ibhw7ZNOg4oxf31zD/sWq1ZAz/0w1
	 4bicJQbqmMLCLLmpvHKa35pNoUqFSF8+9oYfYOp4H7JPQIOC4jZGsR8v8M85+kzr4uhHi
	 4a5VLdrtWwaTqPuE7yBYhMDKbXYB/NI0J/97N9zf0VWhfddXsI1Dzh6ysDESoiVHXHrcU
	 dR0NUItHXYBNGpNu/533q2vFOwF0RkN+79q/h/JVDx+ouIYOhfrjRcOKOuX4y3xy8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EB7606A336
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EB7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kalf2WyG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1482098f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 17:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076837; x=1798681637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=kalf2WyGZ/AhC62HUbC0qt2rSkNFqgv81Za6ZxgtxoxAEvff+zog2C7IPk4pMV6b7q
         vo+0RTb6Xv/WYa/r4nG8mgVShi2wFfPjtenqlCmPs27HgEoYRqTYn4QG3VaOHwRtWbot
         /Bp7gPJzWHmcp45cUYKX2KgGg31+SVqquykcVnssjEEqAhDKYraeF86n1soVWcJnxTYm
         6AYVuzty/A0R6szkXLIbHGy507Tw5wufxYueoA+ubrnsPBFYFzhPYeMHq2T5q3if1+/D
         JDV7TTYpgd5QLab6rFG9PRFsB6X3gaxr4ZUoDC4I+agRbgrc1kcaunehd97cl2VX3MNa
         u9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076837; x=1798681637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vj+hqyRnEwNpylttVi2pdLGXAhoEAtm4+hypKdUeOI=;
        b=R3bAx+x0OoV4WVFdXjnSaw/Z1FXpyNOGcz8fzQHoPqlnjft0rkQHz8iJqF6K2yB30Y
         gkvrRDhvWGe4VjxQkhnH6NegypOZFA4y2aJnPtQ7VuXnqZmWw1IEVQxButtT7wUa+hY8
         X7+RBwwx2RhL0JvQYJWkVxxxIKArUyl/NIF+paDm9roKDDdoWCDd5XTkPt9Pxoylro/I
         Y2xxChpsDJXyfHw4tZYSHfv5DpkjQI6NW/iH+nbtYm0oKPmo7aobiybYsf4h5KeNDGG6
         7coj/YCsdD5rH7/CTHUfIbl5uIsfaTjkN1f2MwU4hEtzU+M3UYNiyL9Uc8h5v7wbQB5O
         FFmA==
X-Forwarded-Encrypted: i=1; AL+hErHwwfzYfz1s3ixdn5c9Z9u8R3+VVACSUBm3X6VmUblvaemEW2T2EWLXCo3w3mpaJh9d61akk6mC8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgQ7cg29lXiAh0WCVMRUc5YtcTq6MQol8Ds5qd8tYQNAfLax1h
	NVnrWEZZIYhA+DsjGSF9dt3fTC9kDxSKaK0lQ2A2N4zhBk0Q8exXj24J
X-Gm-Gg: AZFdTZdVdQM83pHhICqkjh3+LW9P7Q6eig/ijRz9WegYkamk3yqwZaOfeQlq/C9BNJQ
	YMH+j/npCCRjBP/0kUayeBbHoV6DhRZQJAWXAkELrQLu/cQdlK5Eadlr2Dsnypsz8abQeYsRmOE
	RZYcd1GnBCGPBISU6scemX2jYv2l+0TYJvanFqqfu3alAPDM0bl94CuGAjgA0w8qL7Ji3w3DGdH
	219iHNHrn7/kq23pO0TaTS8d1m7wQEnV/JnCr2hV6u86OuA/Kiww7h+MFYVYKu1VDxTm54VDZbA
	SwbSy/n1r7XCwebJ5YuMg8oi7Xv2m5K3nqfyeqessVs1AmYfzbGKVJ3Nr0zW+uHMc5fX4xM8vn+
	NXWeOZvwCsoBuvownOKfbnRHUdy1te8YURYJNAwheeRAfxUXpb9K6/EOVhLojZpSS2bFKepLzhh
	oghZYW9H3Ooug235GPXUgnYeRd4jkZkbD3iUsXvY/Psc+cNibuZt4e2LmLouODMv0NnucnHV+38
	M3qLBJ2xqotGL3hbRIca+2/Cqd00xT8epXHTUw7o9aUGS0b5G48ncCHTZ7oqnWHIx6Hti0l5vOA
	3io3JVl37GpgLtCSed+TRFS8dnrtolQe30PHzi31/Uy17KKt27ZKcdIjgdAIvKcgdySX7mCTHCS
	gLCgaWIyKv9Ego3JOfsk=
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr12101936f8f.40.1798076836885;
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm2852527f8f.5.2026.12.23.17.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:16 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Thu, 24 Dec 2026 03:47:06 +0200
Message-ID: <20261224014707.14265-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261223140047.1414687-1-akuchynski@chromium.org>
References: <20261211161608.1773-2-tvlad744@gmail.com> <20261223140047.1414687-1-akuchynski@chromium.org>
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

Hi Andrei,

Thanks for the review. I sent v4 [1] shortly before your mail, so this
refers to its code.

Canceling con->work in ucsi_unregister_port() is cleaner than doing it
in both callers; I will do that in v5.

I would like to keep the rest of the locking as in v4, for these reasons:

- ucsi_ccg_sync_control() indexes ucsi->connector for SET_NEW_CAM, which
  can run until the ports and altmodes are unregistered. So
  ucsi->connector has to stay valid until the port loop finishes. v4
  still clears it too early in the error path of ucsi_init(), I will fix
  that in v5.

- Because ucsi->connector is still non-NULL during that loop, v4 checks
  ucsi->ntfy under ntfy_lock in ucsi_resume(). Otherwise a concurrent
  ucsi_resume() (for example from cros_ucsi_write_timeout() or
  cros_ucsi_event() on PD_EVENT_INIT) can queue resume_work again after
  ucsi_unregister() cancels it, and ucsi_resume_work() then walks
  ucsi->connector while it is being freed.

- Since ucsi_resume() checks ucsi->ntfy and ucsi_resume_work() walks
  ucsi->connector, ucsi->connector has to be published before ucsi->ntfy
  in ucsi_init(); otherwise a concurrent ucsi_resume() in between could
  dereference NULL.

- With ucsi->ntfy cleared under ntfy_lock, no new connector work can be
  queued, so cancel_work_sync() in ucsi_unregister_port() is enough.
  disable_work_sync() was added in v6.10 and the patch is tagged for
  stable.

- EVENT_PENDING still has to be cleared after canceling con->work,
  otherwise all later connector changes are dropped after re-registration.

Does that look reasonable to you?

[1] https://lore.kernel.org/all/a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com/

Thanks,
Vladyslav

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326895;
	b=MKJjokhKA8YCawKR0v2Oss+93q3oIIH1H3QJqLgaJCN9tjomE47FiWOFXoUWf0cIJpD8
	 ouaVljpmTBQnNYhD+rMXS2tJlnW9t2O1wXnp5ojbtH+EnB0ecRUgDZRojwr6qF1/dmi6h
	 d08OLxPnrqK2hW2hm/zM9xoJGRrdf9RK1bRvoTAImxfeBtC5JcW8rWpYGFZs4NDnaHp68
	 SETeRaB9dFVFjabUoNI1ITH8OAD9JZ+v2Axbpuxmc384sdsZ3X5P0Luj2y/p2fzeDAo6C
	 ZFYKQMLoux80KUjVlmscMXAUfj4Cto09szm2SaoJyZDEfSX1PIBvgCMQQa8O0cgS5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
	b=BuWObLMm6S6GKgXKwgwLfgAR8YRFGavcldGNh2CG6YvXQ013v8sz2jW8pJhVbPdkoXgo
	 BE/E+Sr4nobQEtFIT05pRzEXYG27e9fLKZ1SPICZKL6i679jY7V+v0xhs11ZsJGemKgZb
	 UGFHElXxr0cIGteGUGlErSH9sH6Vh1eMT0zUA7EGZLOw9gg4VTqfpP6xtcjGqZl2X+93z
	 rVe9ekvtZ2FE0/d2HD9Tay0IaA26IKQEGQGBNn0AgToA2wYrBZ1bv3g/SKfVDGTKTpf3f
	 5w+uuKde5zfd9yUB5Si+FzaIIfmv2C6qiaPX2Z0rM4OMuPq0VcrVIDjxwN5RvBdoS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GwFHXPWQ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7255560A3825
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7255560A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GwFHXPWQ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso202578c88.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326893; x=1796931693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
        b=GwFHXPWQu/UQxk7hKwvSMAqV98mWZMq4lSXVoZP7HD1uW2jVWFWLfYh4C1dQzbSulU
         gzomYlHT6NTn1puwusPbixiZARFLiEUFrkA1gzwP/SY1XHsKtTCalo5hYDzReB3iAC01
         7Ka0NIcmv6XtC7q2QllEwn9PzIs5CKxeEyNQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326893; x=1796931693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
        b=t8C03mLxWvp84ntwrrdTP1VVArBGjnSVTYLselZk/Ic7Jl5c2oaYAFxuBc9k5+Yk8W
         RCXD1FhNm3vEKhQmGkUYdRGFs/0lFgOejcLIXuKfASJicosU4OaRnL+z0IaV4rbQXkGh
         AuS8tYAh1eSyPkboEaGjJEQQOynLSRbWFwyJVZ29p+hIOFP59UWfqYPpuF7pnRVhsMm9
         FCUVLLDnFPvouYRPDWC5BEp8I2iBhNxwi2GrGwhDmXNqhtmQUiiskaElFb0TJLNSBhxx
         oC7X4QH7X9SdBbPEo2X2OBIy5Gh3MKdDR+5GRgyJ6A86J8k4zScUNsthwHGy3Z8lesIm
         /cFA==
X-Gm-Message-State: APuU4Z8v8W5wGAezzh8fDLkc5rn8spyFYOLZ9Xb/CxQrCOf9JevwH0dj
	tgrBtm12X4ikhvf6Jm0b9b2xsPn7ISHs7btNdT6oFCO6IAxtB6DoLGvyPlsD5vEIng==
X-Gm-Gg: AZFdTZfhMTbaC9WIdHZuMXwjfslKm1WTqivQX35oLib8qa1h5Y436Oj92zkvBoG1Sdd
	nAwjS/g+fDF9EP/2Q+tg6pseF6l4bDnzc9D2ApHtl5squ6Zx8Vsn3dv2WZTHAJTdWs+FDwkcoiu
	MpNob/jbmA3TN5TIJBWg3xvOFowBw/mT+aTaIPi7Roqw8lbQXV65s+bjxAKXIKLQ3Sgg9xMUsIT
	ExU6szxD1yJs4Zwm/MiSoG3rtq48X8+GTRJSO2VTZVrVwNa+B31HsNnjEI2jDHuco5UDpy1/8jd
	wLl7prJ8O5tnUz0rMVpzWlkfnWHkUTgZKMzaLiYjs8O4KhwqD2yNIPVS45OlDU8dcKO1D4Kzx0z
	2xF76I1e+5fmO16X1gHWHmvzS/fWT2Zm33O3C5qBye+jb+/LIRsPqy1gHYdamAGUBMB/Ruu7YEu
	BssRcT0hNGOeeQHxYekfD8s+QryYLxnNNySXWhbK7YSDqYjKVBObrcGH3eN37H+AetepMgoFLPR
	4lMylRCoG1dF+0/PYFhIQZgnS/5lejLqvRjqeAQ4du7vuNxXarkaXOSUPmUkJP5JIhhVkFflR6P
	SDk3y0ozyNRYHNahsoFeO52ARatreBxgfO6Vjjupsg97nlfn9vQJuwjsZHiu5KM8O7g=
X-Received: by 2002:a05:7022:3c0c:b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b55688bbeemr35588852c88.15.1796326893399;
        Thu, 03 Dec 2026 11:41:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38567ea2cc5sm117491905eec.29.2026.12.03.11.41.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:32 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 0/5] PM: runtime: Refresh last_busy docs and deprecate *_autosuspend()
Date: Thu,  3 Dec 2026 11:41:01 -0800
Message-ID: <20261203194116.2654103-1-briannorris@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Now that rpm_idle() and __pm_runtime_idle() update power.last_busy
before suspending or dropping the usage count [1], pm_runtime_put(),
pm_runtime_put_sync(), and the PM_RUNTIME_ACQUIRE*() macros
automatically update power.last_busy and respect any configured
autosuspend delay.

This means:

(1) several docs need updating; and
(2) there's room for simplification in recommendations.

For (2), the following are now nearly identical in functionality:

 pm_runtime_put_autosuspend()                == pm_runtime_put()
 pm_runtime_put_sync_autosuspend()           == pm_runtime_put_sync()
 PM_RUNTIME_ACQUIRE_AUTOSUSPEND()            == PM_RUNTIME_ACQUIRE()
 PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() == PM_RUNTIME_ACQUIRE_IF_ENABLED()
 pm_runtime_active_auto guard                == pm_runtime_active guard
 pm_runtime_active_auto_try guard            == pm_runtime_active_try guard
 pm_runtime_active_auto_try_enabled guard    == pm_runtime_active_try_enabled guard

The primary differences are:

 (a) the *_autosuspend() suffixes bypass .runtime_idle() [2]
 (b) pm_runtime_put() returns void rather than int [3]

There's little reason to notice those differences, and therefore it
makes little sense to have runtime PM users make a choice between them
-- we should simply recommend the simpler-named choice (e.g.,
pm_runtime_put(), rather than pm_runtime_put_autosuspend()), and prepare
to remove the suffixed versions.

This series addresses (1) by adapting the docs to the recent code
updates, and addresses (2) by deprecating the unnecessary APIs and
providing updated recommendations.

As eventual follow-up, once the recent updates settle in a release, I
figure we can:

 * turn the deprecated APIs into aliases of their replacements

 * later, choose whether to treewide replace the deprecated APIs, or
   else add soft hints to move them over time (checkpatch?)

Regards,
Brian

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting autosuspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() paths")

[2] .runtime_idle() should go away eventually, per discussions here and
    elsewhere:

    https://lore.kernel.org/all/avXs826ikSctpUnA@google.com/

    Additionally, any autosuspend-enabled driver should generally:
     - not implement .runtime_idle() at all, or
     - not notice the difference (because .runtime_suspend() should
       share similar "idle" conditions)

    If this is somehow wrong, we should notice (and fix it) in the
    process of .runtime_idle() removal.

[3] Much of this series has landed:

    [PATCH 00/13] PM: runtime: Convert pm_runtime_put_autosuspend() and friends to a void function
    https://lore.kernel.org/all/20261006231900.3230373-1-briannorris@chromium.org/


Brian Norris (5):
  PM: runtime: Drop excess last_busy update from docs
  PM: runtime: Document automatic last_busy updates for idle/put helpers
  PM: runtime: Deprecate *_autosuspend() put and guard helpers in
    pm_runtime.h
  PM: runtime: Update autosuspend helper recommendations in docs
  PM: runtime: Reduce *_autosuspend() choices in doc Examples

 Documentation/power/pci.rst        |   4 +-
 Documentation/power/runtime_pm.rst | 104 ++++++++++++-----------------
 include/linux/pm_runtime.h         | 104 ++++++++++++-----------------
 3 files changed, 89 insertions(+), 123 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


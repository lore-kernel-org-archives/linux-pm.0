Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459826;
	b=MulULe9DRc8zlp1IJKhyfGEGiKe8pe5di+GIktkYP6Y0Yjj2GQc69OTSYgVKSgESozcd
	 CipTa/pgScX49A4/n82vsMvCV+3C4VnDvKNiEPuq2a6Tp/w2xMcsfbS5mXl2jlAbFmAIP
	 14KsuJUulhSOTOhiLERbQ6C7L+aDKEFKPUK8xo94d56WhfAtpjsvmbU0at80POmJX7mk9
	 BN8szZJeGAhntHVsk3CrKRZ03J8EbjpKK4eJ8kzgTEbScF/nuwJ4wSGeVIMjPJ+Tt8tWj
	 zbpjDP7K/UlNplkSf51yh84ny2qpf1lMj7xOl9OZvViU9hJdn3Ulo4QOoAl77ndBDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459826;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=3aGZ+N3EZuAXoBUx6G/HxKP3G0s+UC9rOsZ/LP6z/6I=;
	b=jPaG6ntO2lcLEKm3UNBrSxodVylj/9CY5OUoKaAtNxHhr3S45dwpUi+4L6vIydrNM40i
	 dEke/1cxwXjIPULUxtwtK1fYK+oZtPthB+KnxVWxGE+xc7Xv5rUj11e+1fKaPmFSawe/Y
	 5rYXafJ7neaq0nmVUgy5gHsdgoTGypE7EeX7+Q0UunfLs38NnfrSU6WYarCL24GYm1zur
	 3RD27SwjqsOIM7x+Ha4g6BfIOwJd6dJYF/djBmGcfudOsyNs9N4zPP+sJj2q197w7sl0u
	 72Giagc0YWvitNdsJJTR7iFzp96cmO2q7OXd+B+DIgQgeZEmi9l3KmX5y8Eg9fyFc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=iXPQ55Wz;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=GZHiGJs7;
	arc=none smtp.remote-ip=188.121.53.10
Received: from sxplsmtpa04-01.prod.sxb1.secureserver.net (sxplsmtpa04-01.prod.sxb1.secureserver.net [188.121.53.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C5E606A324
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C5E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=iXPQ55Wz;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=GZHiGJs7
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxPBxx7pk4YegdxPExBXdb; Wed, 16 Dec 2026 22:23:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459810;
	bh=3aGZ+N3EZuAXoBUx6G/HxKP3G0s+UC9rOsZ/LP6z/6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXPQ55WzCPKQESo1Af+UwRDEc9EZRDyWTgzoo71jJX2zayhwwCYORkQdM0Bx8xX4v
	 aoOaarMR16GunEPAbz3nfcUKMhaMLy/7lIWVOH7Y9N17s42hDxYtL5lnInq/8I8m34
	 0rUPMtNGPYr07dm5R4Q8fMm5HMPHR2YHzxsvScbzKOHc/derEpGGpmNkgIYDke3uf2
	 qdeE3Rhg4jAKq6S9w0n6W68Saq8Ujx42CR/HRCQSjchCxxaqqJb22beor7+w0PmR4K
	 shveCldOygTGPKc5Iyd8aXOTSr4PhFvG0LFZP1Oq4VutLnSrKjs535LgsVZpRGWAeU
	 MyBoOR13NaCKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459810;
	bh=3aGZ+N3EZuAXoBUx6G/HxKP3G0s+UC9rOsZ/LP6z/6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZHiGJs7iMPyKXynof5hHFy82CRrqIGGJyyfmh6G4MtuujH50fL222FaHC7IllVAk
	 154PIu52favkd3ogi7JMLpaIO0tvLj4hHRj/9uz2/2iNHPZsd71vxFU4Ew6XHStXF4
	 qIXU4Yx26qgAJ3BO36y+/CVR+VzpqQsIc1mzmDyL4R2V25JgnZoG9cy8d4d2iiT/2u
	 3LYMs4Seam/TcbSq/BvyEg4Gw7MR8/DCnVK/ZDAK8wQ+Q3vFuY61FUU5n1Tn7A51O9
	 q9yaTbL4IsA8eWxE5KJAip0Z2AYSJyCrR/30UwAd7kSEJIZei78XgA3JOdue+MvHPC
	 61ESm/u/PoB4g==
X-CMAE-Analysis: v=2.4 cv=frRJ914f c=1 sm=1 tr=0 ts=6b230f61
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=VwQbUJbxAAAA:8 a=iox4zFpeAAAA:8 a=_TajCKKD-gpea7MC7UUA:9
 a=ctH_qozkpUrkr3SVbfwb:22 a=WzC6qhA0u3u7Ye7llzcV:22
Feedback-ID: 04c0ae5172ad00e15af2443c9a081ea9:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-pm@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 6/7] tools/thermal: Add interactive acerhdf hardware test
Date: Wed, 16 Dec 2026 23:22:35 +0100
Message-ID: <20261216222238.58175-7-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfCETyOy5QFwILG6yMEqbDTOXDayDU+4+egLFKIdS2E+iLg9iWr1DyWvoXEOV1jofQ/buwAmi3c5eqLl7hd9+9qRKXE/OqeqHwcLYJVw81tLr2WmTyHoL
 eNGUGgo1nRQcjYO7Lr47ABMG9Uzw6VTU2ml5y+GKD5REinrU/EyrbOD6XIpk9AHkNz+oGuMUQtlWN2OLpFadaZTNFKPinaR2S9dlNQuQex9WqInkTT6kKATP
 1T0Km5FFFqwGuh5/phUOhymvIBtbbQ46mxA2i5OOyoO8rrrPXpOI+Sc/7UhVf8LwI4JhvXwqdBe9I8TALCgus2Ig0sDHiB3sX3tMUROthl7YgsLyhIhSbx/f
 ISOTONds+99kVq4zi+V2TR88P1UKruXh1owXqUmJwLooV05oSyyDkKI8up8i6pD2uF9i3FJUDwcETYHHrkJn54SoWgqVqnyH92b8CjbPl8BQoVpyDAm325yl
 pVuYNIFHhCsTxzBem2H4EBOYCza2DvagY9Z6/tCzTzumrrvEDpj58rozEwvdSXBnMaQFTDM1SS2iVyvAmXB6nijW0eQNKRJuwT7szw==

Exercise acerhdf fan thresholds, mode switching, and suspend and resume
on an Acer Aspire One AOA110. Log thermal readings and cooling states
and prompt the operator to report whether the fan is audible.

Document how to run the test with a matching kernel and module.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 Documentation/admin-guide/thermal/acerhdf.rst |  93 +++
 Documentation/admin-guide/thermal/index.rst   |   1 +
 MAINTAINERS                                   |   2 +
 tools/thermal/acerhdf/aoa110-test.sh          | 633 ++++++++++++++++++
 4 files changed, 729 insertions(+)
 create mode 100644 Documentation/admin-guide/thermal/acerhdf.rst
 create mode 100755 tools/thermal/acerhdf/aoa110-test.sh

diff --git a/Documentation/admin-guide/thermal/acerhdf.rst b/Documentation/admin-guide/thermal/acerhdf.rst
new file mode 100644
index 000000000000..d9041317c99e
--- /dev/null
+++ b/Documentation/admin-guide/thermal/acerhdf.rst
@@ -0,0 +1,93 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Acer Aspire One fan control
+==========================
+
+The acerhdf driver reports temperatures and can take over fan control from
+firmware on supported systems. The following interactive test exercises fan
+control on an Acer Aspire One AOA110.
+
+Running the test
+----------------
+
+Boot the kernel under test with acerhdf built as a module and copy its
+matching acerhdf.ko to the A110. From a local terminal, run the script as
+root from the kernel source tree::
+
+    sudo bash tools/thermal/acerhdf/aoa110-test.sh /tmp/acerhdf.ko
+
+Use --list to display the numbered test cases, or select a single case
+with --case. For example, to run only the hot suspend and resume test::
+
+    sudo bash tools/thermal/acerhdf/aoa110-test.sh --case 7 /tmp/acerhdf.ko
+
+The cases are:
+
+1. Load-time enable and three heat/cool cycles.
+2. Sysfs enable and three heat/cool cycles.
+3. Cold disable and re-enable.
+4. Warm disable and re-enable.
+5. Cold suspend and cold resume.
+6. Hot suspend and cold resume.
+7. Hot suspend and hot resume.
+8. Unload with the fan forced off. Repeat three times and verify firmware
+   control after each unload by reloading with kernel control disabled.
+9. Suspend and resume with the zone disabled, then re-enable it.
+10. Disable and re-enable within the hysteresis band, approaching it
+    once from below and once from above.
+
+The script unloads any existing acerhdf module and loads the supplied
+module. It checks the thermal zone and its bound cooling device, sets the
+fan-on and fan-off temperatures to 54 and 52 degrees Celsius, and records
+the sensor readings, cooling states and operator observations in a log.
+Case 10 loads the module with trips at 58 and 51 degrees Celsius. The
+wider band gives the script more time to toggle the zone between trips.
+
+The sequence runs three heating and cooling cycles with kernel fan control
+selected at module load and three more with it enabled through sysfs. It
+then toggles kernel fan control below the lower trip and at the upper trip,
+and tests cold and hot resume separately. The suspend variant is selected
+by the system's current mem_sleep setting. Each suspend starts with a
+ten-second countdown. For cold resume, leave the machine asleep for one
+minute before pressing the power button. For hot suspend, the script
+keeps the CPU loaded for 30 seconds after the upper trip and through the
+countdown. For hot resume, press the power button as soon as the machine
+is asleep.
+The script stops the load before entering suspend and continues
+automatically after wake. It records any difference from the intended
+temperature and checks the cooling state against the actual reading.
+Outside the hysteresis band, the expected state must appear within five
+seconds and while the temperature stays in the corresponding range.
+If the reading is within the hysteresis band, it checks the next upper
+and lower trip crossings.
+
+The script keeps one load worker per online CPU running during the
+upper-trip listening prompt so the machine does not cool before you listen.
+Press y, n or ? to answer. The script stops the load when you answer or
+after ten seconds. It also stops the load at the test temperature ceiling,
+on heating timeout, and before suspending. On exit it attempts to return
+fan control to firmware and unloads the test module.
+
+Interpreting the results
+------------------------
+
+Cooling state 0 means the driver has forced the fan off. State 1 hands
+control to firmware, which may leave the fan quiet. The script logs
+audibility separately from the cooling-state checks.
+
+When heating from below the lower trip, state 0 should persist until the
+temperature reaches the upper trip. When cooling from the upper trip,
+state 1 should persist until the temperature falls below the lower trip. Re-enabling kernel control below
+the lower trip should bring back state 0 without waiting for a new trip
+crossing. Test that case with the kernel under test, since the behavior
+also depends on its bang-bang governor.
+
+Keep the log when reporting a failure. It contains the kernel release,
+BIOS version and observed states. The script records any cases it could
+not observe, such as cooling through the hysteresis band between samples.
+
+The final result includes cleanup. Exit status 0 means the checks passed.
+Exit status 1 indicates a failure. Exit status 2 means at least one check
+was skipped or inconclusive. An uncertain or missing audible observation
+is inconclusive. An audible fan when the EC reports forced off fails the
+check. A quiet fan in firmware AUTO is permitted.
diff --git a/Documentation/admin-guide/thermal/index.rst b/Documentation/admin-guide/thermal/index.rst
index e48bc0a1951b..858a7901a8cb 100644
--- a/Documentation/admin-guide/thermal/index.rst
+++ b/Documentation/admin-guide/thermal/index.rst
@@ -5,5 +5,6 @@ Thermal Subsystem
 .. toctree::
    :maxdepth: 1
 
+   acerhdf
    intel_powerclamp
    intel_thermal_throttle
diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..b154f1209282 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -267,7 +267,9 @@ M:	Peter Kaestle <peter@piie.net>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 W:	http://piie.net/?section=acerhdf
+F:	Documentation/admin-guide/thermal/acerhdf.rst
 F:	drivers/platform/x86/acerhdf.c
+F:	tools/thermal/acerhdf/
 
 ACER WMI LAPTOP EXTRAS
 M:	"Lee, Chun-Yi" <jlee@suse.com>
diff --git a/tools/thermal/acerhdf/aoa110-test.sh b/tools/thermal/acerhdf/aoa110-test.sh
new file mode 100755
index 000000000000..8c82550445c3
--- /dev/null
+++ b/tools/thermal/acerhdf/aoa110-test.sh
@@ -0,0 +1,633 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+set -euo pipefail
+
+fanon=54000
+fanoff=52000
+heat_limit=65000
+heat_timeout=600
+listen_timeout=10
+cool_timeout=240
+settle_timeout=5
+cases=(1 2 3 4 5 6 7 8 9 10)
+case_names=(
+	[1]='Load-time enable and three heat/cool cycles'
+	[2]='Sysfs enable and three heat/cool cycles'
+	[3]='Cold disable/re-enable'
+	[4]='Warm disable/re-enable'
+	[5]='Cold suspend / cold resume'
+	[6]='Hot suspend / cold resume'
+	[7]='Hot suspend / hot resume'
+	[8]='Unload with fan forced off'
+	[9]='Suspend and resume with kernel control disabled'
+	[10]='Re-enable in the hysteresis band from both directions'
+)
+workers=()
+zone=
+cooler=
+loaded=0
+results=()
+case_result=PASS
+tests_done=0
+current_case=
+kernel_log_start=
+
+inconclusive()
+{
+	printf 'INCONCLUSIVE: %s\n' "$*"
+	case_result=INCONCLUSIVE
+}
+
+die()
+{
+	printf 'FAIL: %s\n' "$*" >&2
+	exit 1
+}
+
+stop_load()
+{
+	if [[ -n ${workers[0]:-} ]]; then
+		kill "${workers[@]}" 2>/dev/null || true
+		wait "${workers[@]}" 2>/dev/null || true
+		workers=()
+	fi
+}
+
+cleanup()
+{
+	local status=$? result messages
+
+	trap - EXIT
+	stop_load
+	if (( loaded )); then
+		if [[ -n $zone && -w $zone/mode ]]; then
+			if ! printf 'disabled\n' > "$zone/mode"; then
+				printf 'FAIL: could not disable the thermal zone\n' >&2
+				status=1
+			fi
+		fi
+		if ! rmmod acerhdf; then
+			printf 'FAIL: could not unload acerhdf\n' >&2
+			status=1
+		fi
+	fi
+	# Include new kernel warnings and errors when the ring buffer is readable.
+	if [[ -n $kernel_log_start ]]; then
+		messages=$(dmesg --raw 2>/dev/null | KERNEL_LOG_START="$kernel_log_start" awk '
+			found && /^<[0-9]+>/ {
+				level = $0
+				sub(/^</, "", level)
+				sub(/>.*/, "", level)
+				if (level % 8 <= 4)
+					print
+			}
+			$0 == ENVIRON["KERNEL_LOG_START"] { found = 1 }
+		') || messages=
+		if [[ -n $messages ]]; then
+			printf '\nKernel warnings and errors during the run\n%s\n' "$messages"
+		fi
+	fi
+	printf '\nResults\n'
+	if (( status == 1 )) && [[ -n $current_case ]]; then
+		results+=("FAIL $current_case. ${case_names[current_case]}")
+	fi
+	for result in "${results[@]:-}"; do
+		[[ -z $result ]] || printf '%s\n' "$result"
+	done
+	if (( status == 0 && tests_done )); then
+		for result in "${results[@]}"; do
+			if [[ $result != PASS* ]]; then
+				status=2
+				break
+			fi
+		done
+	fi
+	case $status in
+		0) printf 'PASS: all checks completed\n' ;;
+		2) printf 'INCONCLUSIVE: some checks were skipped or could not be verified\n' ;;
+		1) printf 'FAIL: test run failed\n' ;;
+		*) printf 'ABORTED: exit status %s\n' "$status" ;;
+	esac
+	printf 'Log: %s\n' "$logfile"
+	exit "$status"
+}
+
+load_driver()
+{
+	local path param value mode
+
+	zone=
+	cooler=
+	insmod "$module" verbose=1 "fanon=$fanon" "fanoff=$fanoff" "$@" ||
+		die "could not load $module"
+	loaded=1
+
+	for path in /sys/class/thermal/thermal_zone*; do
+		[[ -r $path/type ]] || continue
+		[[ $(< "$path/type") == acerhdf ]] || continue
+		zone=$path
+		break
+	done
+	[[ -n $zone ]] || die 'acerhdf thermal zone missing'
+
+	for path in "$zone"/cdev[0-9]*; do
+		[[ -r $path/type ]] || continue
+		[[ $(< "$path/type") == acerhdf-fan ]] || continue
+		cooler=$path
+		break
+	done
+	[[ -n $cooler ]] || die 'acerhdf cooling device is not bound'
+	[[ $(< "$zone/policy") == bang_bang ]] || die 'expected bang_bang policy'
+	[[ $(< "$zone/trip_point_0_type") == active &&
+	   $(< "$zone/trip_point_0_temp") == "$fanon" &&
+	   $(< "$zone/trip_point_0_hyst") == "$((fanon - fanoff))" ]] ||
+		die 'unexpected active trip or hysteresis'
+	[[ $(< "$cooler/max_state") == 1 ]] || die 'expected maximum cooling state 1'
+	for param in fanon fanoff; do
+		path=/sys/module/acerhdf/parameters/$param
+		value=${!param}
+		mode=$(stat -c %a "$path")
+		[[ $(< "$path") == "$value" ]] && (( (8#$mode & 8#222) == 0 )) ||
+			die "expected a read-only $param parameter with value $value"
+	done
+	printf 'Zone: %s, cooling device: %s\n' "$zone" "$cooler"
+}
+
+set_mode()
+{
+	printf '%s\n' "$1" > "$zone/mode" || die "could not set mode to $1"
+	[[ $(< "$zone/mode") == "$1" ]] || die "zone did not enter $1 mode"
+}
+
+sample()
+{
+	local pid
+
+	if [[ -n ${workers[0]:-} ]]; then
+		for pid in "${workers[@]}"; do
+			kill -0 "$pid" 2>/dev/null ||
+				die "CPU load worker $pid exited unexpectedly"
+		done
+	fi
+	temp=$(< "$zone/temp")
+	state=$(< "$cooler/cur_state")
+	[[ $temp =~ ^[0-9]+$ && $state =~ ^[01]$ ]] ||
+		die "invalid reading: temp=$temp state=$state"
+	printf '[%s] temp=%s state=%s mode=%s\n' \
+		"$(date '+%T')" "$temp" "$state" "$(< "$zone/mode")"
+	if (( temp >= heat_limit )); then
+		stop_load
+		die "temperature reached the $heat_limit mC test ceiling"
+	fi
+}
+
+listen()
+{
+	local answer deadline=$((SECONDS + listen_timeout)) status expected=$state
+
+	printf '%s\n' "$1" >&3
+	while true; do
+		sample >> "$logfile"
+		printf '\r\033[KTemp %s mC | state %s | Fan audible? [y/n/?] ' \
+			"$temp" "$state" >&3
+		if (( SECONDS >= deadline )); then
+			stop_load
+			printf '\n' >&3
+			inconclusive "audible observation timed out ($1)"
+			return 0
+		fi
+		if IFS= read -rsn 1 -t 0.25 answer <&3; then
+			:
+		else
+			status=$?
+			(( status > 128 )) || die 'operator input closed'
+			continue
+		fi
+		case $answer in
+			y|Y) answer=audible ;;
+			n|N) answer=quiet ;;
+			\?) answer=uncertain ;;
+			*) continue ;;
+		esac
+		stop_load
+		printf '\n' >&3
+		printf 'Observation (%s): %s\n' "$1" "$answer"
+		if [[ $answer == uncertain ]] || (( state != expected )); then
+			inconclusive 'could not verify audibility in the expected cooling state'
+		elif (( expected == 0 )) && [[ $answer == audible ]]; then
+			die 'operator heard the fan while the EC reported forced OFF'
+		fi
+		return 0
+	done
+}
+
+wait_cold()
+{
+	local deadline=$((SECONDS + cool_timeout))
+
+	while (( SECONDS < deadline )); do
+		sample
+		if (( temp < fanoff && state == 0 )); then
+			return
+		fi
+		sleep 1
+	done
+	die 'did not reach the lower trip with the fan forced off'
+}
+
+start_load()
+{
+	local count i
+
+	count=$(getconf _NPROCESSORS_ONLN) || die 'could not count online CPUs'
+	[[ $count =~ ^[1-9][0-9]*$ ]] || die "invalid online CPU count: $count"
+	printf 'Heating to %s mC with %s CPU worker(s). Listen for the fan.\n' \
+		"$fanon" "$count"
+	for ((i = 0; i < count; i++)); do
+		(while :; do :; done) &
+		workers+=("$!")
+	done
+}
+
+heat()
+{
+	local deadline=$((SECONDS + heat_timeout)) expected=${1:-} seen_band=0
+
+	start_load
+	while (( SECONDS < deadline )); do
+		sample
+		if (( temp >= fanon )); then
+			if [[ $expected == 0 ]] && (( !seen_band )); then
+				inconclusive 'no heating sample in the hysteresis band'
+			fi
+			return 0
+		fi
+		if [[ -n $expected ]]; then
+			if (( state != expected )) && [[ $expected == 0 ]]; then
+				sample
+				if (( temp >= fanon )); then
+					if (( !seen_band )); then
+						inconclusive 'heating hysteresis was not observed'
+					fi
+					return 0
+				fi
+			fi
+			(( state == expected )) ||
+				die "unexpected cooling state below the upper trip"
+			if (( temp >= fanoff )); then
+				seen_band=1
+			fi
+		fi
+		sleep 0.25
+	done
+	stop_load
+	die 'did not reach the upper trip before the heating timeout'
+}
+
+expect_auto()
+{
+	local deadline=$((SECONDS + 5))
+
+	while (( SECONDS < deadline )); do
+		sample
+		(( temp >= fanoff )) || die 'cooled below the lower trip before observing AUTO'
+		if (( state == 1 )); then
+			return 0
+		fi
+		sleep 0.25
+	done
+	die 'fan did not return to firmware AUTO'
+}
+
+heat_and_cool()
+{
+	local deadline seen_band=0
+
+	heat "${1:-}"
+	expect_auto
+	listen 'Upper trip reached, firmware AUTO requested.'
+	deadline=$((SECONDS + cool_timeout))
+	while (( SECONDS < deadline )); do
+		sample
+		if (( temp >= fanoff && temp < fanon )); then
+			if (( state == 0 )); then
+				sample
+				(( temp < fanoff || state == 1 )) ||
+					die 'fan was forced off in the cooling hysteresis band'
+			fi
+			if (( temp >= fanoff && temp < fanon )); then
+				seen_band=1
+			fi
+		elif (( temp < fanoff && state == 0 )); then
+			if (( !seen_band )); then
+				inconclusive 'no cooling sample in the hysteresis band'
+			fi
+			listen 'Below the lower trip, fan forced off.'
+			return
+		fi
+		sleep 0.25
+	done
+	die 'fan did not switch off during cooldown'
+}
+
+cycle()
+{
+	wait_cold
+	heat_and_cool 0
+}
+
+cold_toggle()
+{
+	printf '\nCold disable/re-enable regression\n'
+	wait_cold
+	set_mode disabled
+	sample
+	(( temp < fanoff && state == 1 )) || die 'expected firmware AUTO below the lower trip'
+	set_mode enabled
+	sample
+	(( temp < fanoff && state == 0 )) || die 're-enable did not restore fan-off'
+	listen 'Re-enabled below the lower trip.'
+}
+
+warm_toggle()
+{
+	printf '\nWarm disable/re-enable\n'
+	heat
+	expect_auto
+	set_mode disabled
+	sample
+	(( state == 1 )) || die 'expected firmware AUTO while disabled'
+	set_mode enabled
+	sample
+	if (( temp < fanon )); then
+		printf 'SKIP: cooled below the upper trip during mode switching\n'
+		case_result=SKIP
+		stop_load
+	else
+		expect_auto
+		listen 'Re-enabled at or above the upper trip.'
+	fi
+	wait_cold
+}
+
+suspend_test()
+{
+	local suspend_temp=${1%-suspend} resume_temp=$2 mode=${3:-enabled}
+	local seconds before_temp deadline i wake_instruction
+
+	if [[ $resume_temp == hot ]]; then
+		wake_instruction='Once the laptop is asleep, press the power button immediately.'
+	else
+		wake_instruction='Wait 60 seconds after suspend, then press the power button.'
+	fi
+	if [[ $suspend_temp == hot ]]; then
+		heat
+		expect_auto
+		printf 'Keeping the CPU loaded for 30 seconds before the suspend countdown.\n'
+		deadline=$((SECONDS + 30))
+		while (( SECONDS < deadline )); do
+			sample >> "$logfile"
+			printf '\r\033[KHeat soak: %2ds left | %s mC | state %s' \
+				"$((deadline - SECONDS))" "$temp" "$state" >&3
+			sleep 0.25
+		done
+		printf '\n' >&3
+	elif [[ $mode == enabled ]]; then
+		wait_cold
+	fi
+	printf 'Leave the lid open. The test continues automatically after waking.\n%s\n' \
+		"$wake_instruction" >&3
+	for ((seconds = 10; seconds > 0; seconds--)); do
+		printf '\r\033[KSuspending in %2d seconds (Ctrl-C to abort)' "$seconds" >&3
+		for i in 1 2 3 4; do
+			sample >> "$logfile"
+			sleep 0.25
+		done
+	done
+	stop_load
+	printf '\r\033[KSuspending in  0 seconds.\n' >&3
+	sample
+	before_temp=$temp
+	printf 'Before %s suspend: %s mC, state %s\n' "$suspend_temp" "$temp" "$state"
+	if [[ $suspend_temp == hot ]] && (( temp < fanon )); then
+		printf 'NOTE: below the upper trip at suspend entry\n'
+		# AUTO in the band can still demonstrate a hot-to-cold handoff.
+		if (( temp < fanoff || state != 1 )); then
+			inconclusive 'hot suspend entry was not observed'
+		fi
+	elif [[ $suspend_temp == cold ]] && (( temp >= fanoff )); then
+		inconclusive 'cold suspend entry was not observed'
+	fi
+	printf '%s\n' "$wake_instruction" | tee -a "$logfile" >&3
+	printf 'mem\n' > /sys/power/state || die 'suspend failed'
+	[[ $(< "$zone/mode") == "$mode" ]] || die 'zone mode changed across suspend'
+	[[ $(< "$zone/policy") == bang_bang ]] || die 'zone policy changed across suspend'
+	sample
+	printf 'Resume temperature: %s mC (before suspend: %s mC)\n' "$temp" "$before_temp"
+	if { [[ $resume_temp == hot ]] && (( temp < fanon )); } ||
+	   { [[ $resume_temp == cold ]] && (( temp >= fanoff )); }; then
+		inconclusive "intended $resume_temp resume was not observed"
+	fi
+	if [[ $mode == disabled ]]; then
+		(( state == 1 )) || die 'firmware AUTO was lost across disabled suspend'
+		set_mode enabled
+		sample
+	fi
+	resume_state
+}
+
+resume_state()
+{
+	local deadline=$((SECONDS + settle_timeout)) target
+
+	if (( temp < fanoff )); then
+		target=0
+	elif (( temp >= fanon )); then
+		target=1
+	else
+		inconclusive 'resumed in the hysteresis band; checking subsequent trips'
+		heat_and_cool
+		return
+	fi
+	while (( state != target )); do
+		if (( SECONDS >= deadline )); then
+			die "cooling state did not settle to $target after resume"
+		fi
+		sleep 0.25
+		sample
+		if (( (target == 0 && temp >= fanoff) || (target == 1 && temp < fanon) )); then
+			inconclusive 'temperature left the resume range before state verification'
+			return
+		fi
+	done
+	listen "Verified resume cooling state $target."
+}
+
+unload_test()
+{
+	local attempt
+
+	for attempt in 1 2 3; do
+		wait_cold
+		rmmod acerhdf || die 'could not unload while the fan was forced off'
+		loaded=0
+		load_driver
+		[[ $(< "$zone/mode") == disabled ]] || die 'reload did not start disabled'
+		sample
+		(( state == 1 )) || die 'unload did not restore firmware AUTO'
+		set_mode enabled
+	done
+}
+
+band_toggle()
+{
+	local direction=$1 expected=$2 deadline disabled_temp
+
+	if [[ $direction == heating ]]; then
+		wait_cold
+		start_load
+		deadline=$((SECONDS + heat_timeout))
+	else
+		heat
+		expect_auto
+		stop_load
+		deadline=$((SECONDS + cool_timeout))
+	fi
+	while (( SECONDS < deadline )); do
+		sample
+		if (( temp >= fanoff && temp < fanon )); then
+			(( state == expected )) ||
+				die "wrong cooling state entering the band while $direction"
+			set_mode disabled
+			sample
+			(( state == 1 )) || die 'expected firmware AUTO while disabled'
+			disabled_temp=$temp
+			set_mode enabled
+			sample
+			stop_load
+			if (( temp < fanoff || temp >= fanon ||
+			      disabled_temp < fanoff || disabled_temp >= fanon )); then
+				inconclusive "left the hysteresis band during the $direction toggle"
+			else
+				(( state == expected )) ||
+					die "re-enable lost hysteresis while $direction"
+			fi
+			return
+		fi
+		if { [[ $direction == heating ]] && (( temp >= fanon )); } ||
+		   { [[ $direction == cooling ]] && (( temp < fanoff )); }; then
+			break
+		fi
+		sleep 0.1
+	done
+	stop_load
+	inconclusive "did not observe the hysteresis band while $direction"
+}
+
+usage="usage: $0 [--case N | --list] [path/to/acerhdf.ko]"
+case ${1:-} in
+	--list)
+		(( $# == 1 )) || die "$usage"
+		for test_case in "${cases[@]}"; do
+			printf '%s. %s\n' "$test_case" "${case_names[test_case]}"
+		done
+		exit 0
+		;;
+	--case)
+		[[ ${2:-} =~ ^([1-9]|10)$ ]] || die 'use --list to see the available case numbers'
+		cases=("$2")
+		shift 2
+		;;
+esac
+(( $# <= 1 )) && [[ ${1:-} != -* ]] || die "$usage"
+module=${1:-/tmp/acerhdf.ko}
+(( EUID == 0 )) || die 'run this test as root'
+[[ -r /sys/class/dmi/id/product_name &&
+   $(< /sys/class/dmi/id/product_name) == AOA110* ]] ||
+	die 'this test requires an Aspire One AOA110'
+[[ -r $module ]] || die "cannot read $module"
+release=$(uname -r)
+vermagic=$(modinfo -F vermagic "$module") || die "cannot inspect $module"
+[[ ${vermagic%% *} == "$release" ]] || die "module does not match $release"
+for test_case in "${cases[@]}"; do
+	if (( (test_case >= 5 && test_case <= 7) || test_case == 9 )); then
+		grep -qw mem /sys/power/state || die 'suspend-to-RAM is unavailable'
+		break
+	fi
+done
+{ exec 3<>/dev/tty; } || die 'an interactive terminal is required'
+
+logfile=$(mktemp "${TMPDIR:-/tmp}/acerhdf-aoa110.XXXXXX.log")
+exec > >(tee -a "$logfile") 2>&1
+printf 'Logging to %s\n' "$logfile"
+kernel_log_start=$(dmesg --raw 2>/dev/null | tail -n 1) || kernel_log_start=
+trap cleanup EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
+trap 'exit 129' HUP
+if [[ -r /sys/power/mem_sleep ]]; then
+	printf 'Suspend modes: %s\n' "$(< /sys/power/mem_sleep)"
+fi
+module_version=$(modinfo -F version "$module")
+printf 'Module version: %s\n' "${module_version:-unavailable}"
+printf 'Kernel: %s\nModule: %s\nProduct: %s\nBIOS: %s\n' \
+	"$release" "$module" "$(< /sys/class/dmi/id/product_name)" \
+	"$(< /sys/class/dmi/id/bios_version)"
+if [[ -d /sys/module/acerhdf ]]; then
+	rmmod acerhdf || die 'could not unload the existing acerhdf'
+fi
+
+for test_case in "${cases[@]}"; do
+	current_case=$test_case
+	printf '\nTest %s: %s\n' "$test_case" "${case_names[test_case]}"
+	if (( (test_case == 2 || test_case == 10) && loaded )); then
+		set_mode disabled
+		rmmod acerhdf || die 'could not unload between test cases'
+		loaded=0
+	fi
+	if (( test_case == 10 )); then
+		# The AOA110 can skip the default 2 C band between sensor reads.
+		fanon=58000
+		fanoff=51000
+		printf 'Hysteresis test trips: fan-on %s mC, fan-off %s mC\n' "$fanon" "$fanoff"
+	fi
+	if (( !loaded )); then
+		if (( test_case == 1 )); then
+			load_driver kernelmode=1
+			[[ $(< "$zone/mode") == enabled ]] || die 'zone did not start enabled'
+		else
+			load_driver
+			[[ $(< "$zone/mode") == disabled ]] || die 'zone did not start disabled'
+			set_mode enabled
+		fi
+	fi
+
+	case_result=PASS
+	case $test_case in
+		1|2)
+			for i in 1 2 3; do
+				printf '\nTest %s, heat/cool cycle %s\n' "$test_case" "$i"
+				cycle
+			done
+			;;
+		3) cold_toggle ;;
+		4) warm_toggle ;;
+		5) suspend_test cold-suspend cold ;;
+		6) suspend_test hot-suspend cold ;;
+		7) suspend_test hot-suspend hot ;;
+		8) unload_test ;;
+		9)
+			wait_cold
+			set_mode disabled
+			suspend_test cold-suspend cold disabled
+			;;
+		10)
+			band_toggle heating 0
+			band_toggle cooling 1
+			;;
+	esac
+	results+=("$case_result $test_case. ${case_names[test_case]}")
+	current_case=
+done
+tests_done=1
